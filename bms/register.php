<?php
 session_start();
//Database Configuration File
include('includes/config.php');
//error_reporting(0);
 $bid=intval($_GET['bid']);
if(isset($_POST['ulogin']))
  {
    $bid=$_POST['bid'];
    $fname=$_POST['username'];
    $mobno=$_POST['mobilenumber']; 
    $email=$_POST['email'];
    $password=md5($_POST['password']);

    $ret=mysqli_query($con, "select Email from tbluser where Email='$email'");
    $result=mysqli_fetch_array($ret);
    if($result>0){
$msg="This Email already associated with another account";
    }
    else{
    $query=mysqli_query($con, "insert into tbluser(FullName, MobileNumber, Email,  Password) value('$fname', '$mobno', '$email', '$password' )");
    if ($query) {
    echo "<script>alert('You have successfully registered');</script>";
       
    echo "<script>
    var bid =  '$bid';
    document.location = 'login.php?bid='+bid;
     </script>";
  }
  else
    {
      echo "<script>alert('Something Went Wrong. Please try again');</script>";
    }
}
}

 ?>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="description" content="Blog Management System.">
        <meta name="author" content="PHPGurukul">


        <!-- App title -->
        <title>Blog Management System | Admin Panel</title>

        <!-- App css -->
        <link href="assets/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
        <link href="assets/css/core.css" rel="stylesheet" type="text/css" />
        <link href="assets/css/components.css" rel="stylesheet" type="text/css" />
        <link href="assets/css/icons.css" rel="stylesheet" type="text/css" />
        <link href="assets/css/pages.css" rel="stylesheet" type="text/css" />
        <link href="assets/css/menu.css" rel="stylesheet" type="text/css" />
        <link href="assets/css/responsive.css" rel="stylesheet" type="text/css" />

        <script src="assets/js/modernizr.min.js"></script>

<script type="text/javascript">
function checkpass()
{
if(document.signup.password.value!=document.signup.confrmpassword.value)
{
alert('Password and Confirm Password field does not match');
document.signup.confrmpassword.focus();
return false;
}
return true;
} 

</script>


 </head>
    


    <body class="bg-transparent">

        <!-- HOME -->
        <section>
            <div class="container-alt">
                <div class="row">
                    <div class="col-sm-12">

                        <div class="wrapper-page">

                            <div class="m-t-40 account-pages">
                                <div class="text-center account-logo-box">
                                    <h2 class="text-uppercase">

                                          <?php $query=mysqli_query($con,"select * from tblsite");
while($row=mysqli_fetch_array($query)){
$logo=$row['siteLogo']; 
$wtitle=$row['siteTitle'];
}  ?>              
                                        <a href="../index.php" class="text-success">
                                            <span><img src="assets/images/<?php echo $logo;?>" alt="" height="56"></span>
                                             <font style=" font-size: 20px; font-weight:bold; padding-left: 1%"><?php echo $wtitle;?></font> 
                                        </a>
                                    </h2>
                                    <!--<h4 class="text-uppercase font-bold m-b-0">Sign In</h4>-->
                                </div>
                                <div class="account-content">
                                    <form class="form-horizontal" method="post">

                                        <div class="form-group ">
                                            <div class="col-xs-12">
                                                <input type="hidden" name="bid" id="bid" value='<?=$bid;?>'>
                                                <input class="form-control" type="text" required="" name="username" placeholder="Username" autocomplete="off">
                                            </div>
                                        </div>


<hr>
                                   <div class="form-group ">
                                            <div class="col-xs-12">
                                                <input class="form-control" type="text" required="" name="email" placeholder="Email" autocomplete="off">
                                            </div>
                                        </div>


<hr>
                    <div class="form-group ">
                                            <div class="col-xs-12">
                                                <input class="form-control" type="text" maxlength="10" required="" name="mobilenumber" placeholder="Mobilenumber" autocomplete="off">
                                            </div>
                                        </div>


<hr>
                                        <div class="form-group">
                                            <div class="col-xs-12">
                                                <input class="form-control" type="password" name="password" required="" placeholder="Password" autocomplete="off">
                                            </div>
                                        </div>


                     
                                        <div class="form-group account-btn text-center m-t-10">
                                   
                                     <div class="col-xs-12">
                                                
                                                
                                                <button class="btn w-md btn-bordered btn-danger waves-effect waves-light" type="submit" name="ulogin">Register</button>
                                                
                                                
                                            </div>
                                           
                                        </div>

                                    </form>

                                    <div class="clearfix"></div>

 <a href="../bms/index.php"><i class="mdi mdi-home"></i> Back Home</a>&nbsp;&nbsp;
 

                                </div>
                            </div>
                            <!-- end card-box-->


                    

                        </div>
                        <!-- end wrapper -->

                    </div>
                </div>
            </div>
          </section>
          <!-- END HOME -->

        <script>
            var resizefunc = [];
        </script>

        <!-- jQuery  -->
        <script src="assets/js/jquery.min.js"></script>
        <script src="assets/js/bootstrap.min.js"></script>
        <script src="assets/js/detect.js"></script>
        <script src="assets/js/fastclick.js"></script>
        <script src="assets/js/jquery.blockUI.js"></script>
        <script src="assets/js/waves.js"></script>
        <script src="assets/js/jquery.slimscroll.js"></script>
        <script src="assets/js/jquery.scrollTo.min.js"></script>

        <!-- App js -->
        <script src="assets/js/jquery.core.js"></script>
        <script src="assets/js/jquery.app.js"></script>

    </body>
</html>