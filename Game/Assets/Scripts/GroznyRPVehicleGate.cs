using UnityEngine;

namespace GroznyRP
{
    public class GroznyRPVehicleGate : MonoBehaviour
    {
        public GroznyRPVehicle vehicle;
        public Transform seat;
        public Transform exitPoint;
        public GameObject player;

        public GameObject enterButton;
        public GameObject vehicleControls;

        private bool inside;

        public void ToggleVehicle()
        {
            if (vehicle == null || player == null)
                return;

            if (!inside)
                EnterVehicle();
            else
                ExitVehicle();
        }

        private void EnterVehicle()
        {
            inside = true;

            player.SetActive(false);

            if (enterButton != null)
                enterButton.SetActive(false);

            if (vehicleControls != null)
                vehicleControls.SetActive(true);
        }

        private void ExitVehicle()
        {
            inside = false;

            Vector3 position = exitPoint != null
                ? exitPoint.position
                : vehicle.transform.position +
                  vehicle.transform.right * 2f;

            player.transform.position = position;
            player.SetActive(true);

            if (enterButton != null)
                enterButton.SetActive(true);

            if (vehicleControls != null)
                vehicleControls.SetActive(false);
        }
    }
}
