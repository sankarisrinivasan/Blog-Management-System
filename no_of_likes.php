<?php 
include_once('includes/config.php');
$postid = $_POST['postid'];
$no_of_likes = $_POST['no_of_likes'];

//Update query for no of likes
$sql = "SELECT no_of_likes FROM tblposts WHERE id = '$postid'";
    $result = $con->query($sql);

    if ($result->num_rows > 0) {
        while($row = $result->fetch_assoc()) {
            $no_of_likes = $row["no_of_likes"];
            $sql = "UPDATE tblposts SET no_of_likes = $no_of_likes+1 WHERE id ='$postid'";
    		$update = $con->query($sql);
        }
        return "success";
    } else {
        return "no results";
    }

?>