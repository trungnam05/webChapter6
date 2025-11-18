<%@ page contentType="text/html; charset=UTF-8" %>

<!-- HEADER -->
<%@ include file="header.html" %>

<main>
    <form action="survey" method="post">
        <img src = "image04_1.jpg" style="width:200px">
        <h1>Survey</h1>
        
        <h2>Your information:</h2>
        
        <label for="firstName">First Name</label>
        <input type="text" name="firstName" id="firstName" required><br>

        <label for="lastName">Last Name</label>
        <input type="text" name="lastName" id="lastName" required><br>

        <label for="email">Email</label>
        <input type="email" name="email" id="email" required><br>

        <label for="birthDate">Date of Birth</label>
        <input type="date" name="birthDate" id="birthDate"><br>

        <h2>How did you hear about us?</h2>
        <p>
            <input type="radio" name="heardFrom" value="Search engine" id="heardSearch" checked> 
            <label for="heardSearch">Search engine</label>

            <input type="radio" name="heardFrom" value="Word of mouth" id="heardWord"> 
            <label for="heardWord">Word of mouth</label>

            <input type="radio" name="heardFrom" value="Social Media" id="heardSocial"> 
            <label for="heardSocial">Social Media</label>

            <input type="radio" name="heardFrom" value="Other" id="heardOther"> 
            <label for="heardOther">Other</label>
        </p>
        
        <h2>Would you like to receive announcements about new CDs and special offers?</h2>
        <p>
            <input type="checkbox" name="announcementsCD" id="announcementsCD">
            <label for="announcementsCD">YES, I'd like that.</label><br>

            <input type="checkbox" name="announcementsEmail" id="announcementsEmail">
            <label for="announcementsEmail">YES, please send me email announcements.</label><br>
        </p>

        <p>
            Please contact me by:
            <select name="contactMethod" id="contactMethod">
                <option value="email_postal">Email or postal mail</option>
                <option value="email_only">Email only</option>
                <option value="postal_only">Postal mail only</option>
                <option value="no_contact">No contact</option>
            </select>
        </p>
        
        <input type="submit" value="Submit">

    </form>
</main>

<!-- FOOTER -->
<%@ include file="footer.jsp" %>
