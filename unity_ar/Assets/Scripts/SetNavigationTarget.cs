using System.Collections.Generic;
using System.IO;
using TMPro;
using UnityEngine;
using UnityEngine.AI;
using UnityEngine.UI;

public class SetNavigationTarget : MonoBehaviour
{
    [SerializeField]
    private TMP_Dropdown navigateTargetDropdown;
    [SerializeField]
    private List<Target> navigationTargetObjects = new List<Target>();
    [SerializeField]
    private Slider navigationYOffset;

    private NavMeshPath path; // current calculated path
    private LineRenderer line; // line renderer to display path
    private Vector3 targetPosition = Vector3.zero; // current target position
    private bool lineToggle = false;

    private void Start()
    {
        path = new NavMeshPath();
        line = GetComponent<LineRenderer>();

        if (line == null)
        {
            Debug.LogError("LineRenderer component not found on the GameObject.");
        }
        else
        {
            line.enabled = lineToggle;
        }

        if (navigateTargetDropdown == null)
        {
            Debug.LogError("Navigate Target Dropdown is not assigned.");
        }
    }

    private void Update()
    {
        if (lineToggle && targetPosition != Vector3.zero)
        {
            NavMesh.CalculatePath(transform.position, targetPosition, NavMesh.AllAreas, path);
            line.positionCount = path.corners.Length;
            line.SetPositions(path.corners);
            Vector3[] calculatedPathAndOffset = AddLineOffset();
            line.SetPositions(calculatedPathAndOffset);
        }
    }

    public void SetCurrentNavigationTarget(int selectedValue)
    {
        if (navigateTargetDropdown == null || navigationTargetObjects == null) return;

        if (selectedValue < 0 || selectedValue >= navigateTargetDropdown.options.Count)
        {
            Debug.LogError("Selected value is out of range.");
            return;
        }

        targetPosition = Vector3.zero;
        string selectedText = navigateTargetDropdown.options[selectedValue].text;
        Target currentTarget = navigationTargetObjects.Find(x => x.Name.Equals(selectedText));

        if (currentTarget != null)
        {
            targetPosition = currentTarget.PositionObject.transform.position;
        }
        else
        {
            Debug.LogWarning("No matching target found for: " + selectedText);
        }
    }

    public void ToggleVisibility()
    {
        lineToggle = !lineToggle;

        if (line != null)
        {
            line.enabled = lineToggle;
        }
    }


    private Vector3[] AddLineOffset()
    {
        if (navigationYOffset.value == 0)
        {
            return path.corners;
        }

        Vector3[] calculatedLine = new Vector3[path.corners.Length];
        for (int i = 0; i < path.corners.Length; i++)
        {
            calculatedLine[i] = path.corners[i] + new Vector3(0, navigationYOffset.value, 0);
        }
        return calculatedLine;
    }

}
[System.Serializable]
public class Target
{
    public string Name;
    public GameObject PositionObject;
}