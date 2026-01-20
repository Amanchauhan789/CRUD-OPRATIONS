<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Employee.aspx.cs" Inherits="Javascript.Employee" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <script src="jquery.js"></script>

      <script type="text/javascript">
          var IDD = 0;

          $(document).ready(function () {
              EmployeeShow();
          });
          
              
          function EmployeeShow() {
              $.ajax({
                  url: "Employee.aspx/EmployeeShow",
                  type: "POST",
                  contentType: "application/json;charset=utf-8",
                  dataType: "json",
                  data: '{}',
                  success: function (result) {

                      var data = JSON.parse(result.d);

                      $("#tbl").find("tr:gt(0)").remove();

                      for (var i = 0; i < data.length; i++) {
                          $("#tbl").append(
                              "<tr>" +
                              "<td>" + data[i].empid + "</td>" +
                              "<td>" + data[i].name + "</td>" +
                              "<td>" + data[i].mobile + "</td>" +
                              "<td>" + data[i].age + "</td>" +
                              "<td><button type='button' onclick='Delete(" + data[i].empid + ")'>Delete</button>" +
                              "<td><button type='button' onclick='Edit(" + data[i].empid + ")'>Edit</button>" + 
                              "</tr>"
                          );
                      }
                  }
              });
          }





          function Save() {

             
               if ($("#btnsubmit").val() == "Submit") {
                  $.ajax({
                      url: 'Employee.aspx/Save',
                      type: 'post',
                      contentType: 'application/json;charset=utf-8',
                      dataType: 'json',
                      data: "{A : '" + $("#txtname").val() + "',B : " + $("#txtmobile").val() + ",C : '" + $("#txtage").val() + "'}",
                      success: function () {
                          alert('Data Saved !!');
                          EmployeeShow();
                          ClearData();
                      },
                      error: function () {
                          alert('Data Not Saved !!');
                      }
                  });
              }

              else if ($("#btnsubmit").val() == "Update") {
                  $.ajax({
                      url: 'Employee.aspx/Update',
                      type: 'post',
                      contentType: 'application/json;charset=utf-8',
                      dataType: 'json',
                      data: "{A : '" + $("#txtname").val() + "',B : " + $("#txtmobile").val() + ",C : " + $("#txtage").val() + ", D : '" + IDD + "'}",
                      success: function () {
                          alert('Data Updated !!');
                          EmployeeShow();
                          ClearData();
                      },
                      error: function () {
                          alert('Data Not Updated !!');
                      }



                  });
              }
          }

          function Delete(empid) {
              $.ajax({
                  url: 'Employee.aspx/Delete',
                  type: 'post',
                  contentType: 'application/json;charset=utf-8',
                  dataType: 'json',
                  data: "{D : '" + empid + "'}",
                  success: function () {
                      alert('Data Delete !!');
                      EmployeeShow();
                  },
                  error: function () {
                      alert('Data Not Delete !!');
                  }
              });
          }




          function Edit(empid) {
              $.ajax({
                  url: 'Employee.aspx/Edit',
                  type: 'post',
                  contentType: 'application/json;charset=utf-8',
                  dataType: 'json',
                  data: "{D : '" + empid + "'}",
                  success: function (result) {
                      var data = JSON.parse(result.d);
                      $("#txtname").val(data[0].name);
                      $("#txtmobile").val(data[0].mobile);
                      $("#txtage").val(data[0].age);
                      $("#btnsubmit").val("Update");
                      IDD = empid;
                    
                  },
                  error: function () {
                      alert('Data Not Edited !!');
                  }
              });
          }



          

          function ClearData() {
              $("#txtname").val("");
              $("#txtmobile").val("");
              $("#txtage").val("");
              $("#btnsubmit").val("Submit");
              IDD = 0;
          }

          //.....Validations......//
          function ValidationData() {
              var dabba = "";
              dabba += checkname();
              dabba += checkmobile();
              dabba += checkage();
              if (dabba == "") {
                  Save();
              }
              else {
                  alert(dabba);
              }
          }
          //------Check conditions---------//


          function checkname() {
              var Exp = /^[A-Za-z]+$/
              if ($("#txtname").val() == "") {
                  return 'Please Enter Your Name !\n';
              }
              else if (!Exp.test($("#txtname").val())) {
                  return 'Name Should Be Only Alphabets !\n'
              }
              else {
                  return "";
              }
          }





          function checkmobile() {
              var Exp = /^\d{10}$/
              if ($("#txtmobile").val() == "") {
                  return 'Please Enter Your Mobile Number !\n';
              }
              else if (!Exp.test($("#txtmobile").val())) {
                  return 'Mobile Number Should Be Only 10 Digits !\n'
              }
              else {
                  return "";
              }
          }

          function checkage() {
              if ($("#txtage").val() == "") {
                  return 'Please Enter Your Age !\n';
              }
              else if ($("#txtage").val() < 18 || $("#txtage").val() > 100) {
                  return 'Age Should Be Between 18 and 100 !\n'
              }
              else {
                  return "";
              }
          }



    

      

      </script>




    <title>From</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <center> 
                <h2> Employee From </h2>
            <table border="1">
                <tr>
                    <td>Employee Name : </td>
                    <td>
                        <input type="text" id="txtname" />
                    </td>
                </tr>
         

                <tr>
                    <td> Mobile Number : </td>
                    <td>
                        <input type="text" id="txtmobile" />
                    </td>
                </tr>

                <tr>
                    <td>Employee Age : </td>
                    <td>
                        <input type="text" id="txtage" />
                    </td>
                </tr>
                

                <tr>
                    <td></td>
                    <td>
                        <input type="button" id="btnsubmit" style="background-color:aqua;" value="Submit" onclick="ValidationData()" />
                    </td>
                </tr>

            </table>
                </center>
           
            <table border="2" id="tbl" style="background-color:aquamarine; width:700px">
                <tr style="background-color:red;color:white;height:25px"> <th>Employeee_id</th> <th>Employeee_Name </th> <th>Employeee_Mobile</th> <th>Employeee_Age</th>  <th>    </th>    <th>  </th>         </tr>
               
            </table>
                
        </div>
    </form>
</body>
</html>
