using UnityEngine;

namespace GroznyRP
{
    [RequireComponent(typeof(CharacterController))]
    public class GroznyRPPlayer : MonoBehaviour
    {
        public float walkSpeed = 4f;
        public float runSpeed = 7f;
        public float jumpHeight = 1.5f;
        public float gravity = -20f;

        public GroznyRPJoystick joystick;

        private CharacterController controller;
        private Vector3 velocity;

        private void Awake()
        {
            controller = GetComponent<CharacterController>();
        }

        private void Update()
        {
            float horizontal = joystick != null
                ? joystick.InputDirection.x
                : 0f;

            float vertical = joystick != null
                ? joystick.InputDirection.y
                : 0f;

            Vector3 direction =
                transform.right * horizontal +
                transform.forward * vertical;

            controller.Move(
                direction * walkSpeed * Time.deltaTime
            );

            if (controller.isGrounded && velocity.y < 0)
                velocity.y = -2f;

            velocity.y += gravity * Time.deltaTime;

            controller.Move(
                velocity * Time.deltaTime
            );
        }

        public void Jump()
        {
            if (controller.isGrounded)
            {
                velocity.y = Mathf.Sqrt(
                    jumpHeight * -2f * gravity
                );
            }
        }
    }
}
