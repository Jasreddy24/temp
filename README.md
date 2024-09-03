# lab-1-Jasreddy24
lab-1-Jasreddy24 created by GitHub Classroom

**Name:** Jaswanth Reddy Vulchi 
**Z-Number:** Z23754058 <br> </br>
**Video:** https://youtu.be/V2dekv5oh5I

**Features of the Application:**
1. A user should able to see the tasks and can able to add the new task with the help of "+" sign on the top right of the app screen.
2. A user can able to see the task with the task title, description.
3. The view photo button under the map view should be hidden if the task is incomplete.
4. User can able to select the image from the photo library to finish the task.
6. The selected image from the photo library should be displayed in the map with the help of Image coordinates and Mapkit library.
7. User can able to view the selected image in the other view controller screen in the UI Image view component.
8. Image coordinates can be printed in the console.

<ins> **Step:0 Settingup the project** <br> </br> </ins>
I have downladed the project startup zip from the link, and imported to the xcode. I adjusted the table view constriants in the **TaskListViewController** to mention my name along with my z number. Also, I have modified hardcoded tasks in the Task Class file. I executed the application to see the changes.
![ezgif-5-83842a244e](https://github.com/user-attachments/assets/2abafca4-26fa-41b5-80b5-5e0c8fa42800)

**Modified Hardcoded tasks in the Class Task file.**

![ezgif-5-f3ab850710](https://github.com/user-attachments/assets/a7d9614b-e350-4f05-a089-2c1ace4cf838)

<ins>**Step 1: Get authorization to access the user's photo library**</ins> <br> </br>
We need to import the PhotosUI and with the help of this framework, In the TaskDetailViewController we need to implement the functionality for the button to attach image from the photos library. Since, we are accessing the sensitive information like Image type, size and the cordinates. We need to mention the key and value (NSPhotoLibraryUsageDescription & We need your autorization to attach photo to complete the task) in the info.plist. We used switch case here, the default case should route user to the settings for authorize and if authorization is true then, user can select the photo from the photo library to attach. 

![ezgif-6-4eca413215](https://github.com/user-attachments/assets/a8825fab-dc6e-40b6-8380-12c680afa25c)

If we failed to add the key value details in the info.plist, the app will crash- screenshot attached below for the reference


<img width="800" alt="Screenshot 2024-09-01 at 5 36 32 PM" src="https://github.com/user-attachments/assets/9aca3d92-cb95-470c-8dd9-f5eef4f61d07">

<ins> **Step 2: Create, setup and present the image picker** </ins>

In this step, we need to create the configuration object for configuring, selection limit, filter etc. Then, we will implement this in the presentImagePicker function. Since picker.delegate = self the compiler will ask us to implement PHPickerViewControllerDelegate method and implement required methods.

To resolve this issue, we added an extension class- extension TaskDetailViewController: PHPickerViewControllerDelegate {} and implemented a picker function as well.

This allows user to select the photo from the photo library.

![ezgif-1-922805a8d9](https://github.com/user-attachments/assets/413f7a7a-9f0a-44b0-8878-774eb55cf02f)

Now, we will run the application-

![ezgif-1-9a3e6f0130](https://github.com/user-attachments/assets/243875b1-5e10-479d-90fd-6464853fe409)

<ins> **Step 3: Get the location metadata from the chosen photo** </ins> <br> </br>

With the help of PHAsset we will grab the metadata of the image. And, we printed the image coordinates in the console. If we open the app, the app will terminate once the user click on the photo.

![ezgif-1-83903c7a02](https://github.com/user-attachments/assets/38309eb8-223b-4551-821b-a7d06e758df2)

We can locate the coordinates in the map search-

![ezgif-1-b51621bdc9](https://github.com/user-attachments/assets/6ff6247d-3ce0-44fc-9361-cb0cb63df010)

<ins> **Step 4: Get the image from the chosen photo** </ins> <br> </br>





















