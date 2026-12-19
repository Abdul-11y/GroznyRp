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

        private bool inside;

        public void ToggleVehicle()
        {
            if (vehicle == null || player == null) return;

            if (!inside)
                EnterVehicle();
            else
                ExitVehicle();
        }

        private void EnterVehicle()
        {
            inside = true;
            player.SetActive(false);

            if (seat != null)
            {
                player.transform.SetPositionAndRotation(
                    seat.position, seat.rotation);
            }

            if (enterButton != null)
                enterButton.SetActive(false);
        }

        private void ExitVehicle()
        {
            inside = false;

            player.transform.position = exitPoint != null
                ? exitPoint.position
                : vehicle.transform.position + vehicle.transform.right * 2f;

            player.SetActive(true);

            if (enterButton != null)
                enterButton.SetActive(true);
        }
    }
}
