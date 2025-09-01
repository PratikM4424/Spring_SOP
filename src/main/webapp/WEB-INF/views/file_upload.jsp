<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@taglib prefix="c" uri="http://www.springframework.org/tags" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css"
	integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm"
	crossorigin="anonymous">
<title>Insert title here</title>
</head>
<body>
<body>
	<jsp:include page="head_foot/navbar.jsp" />
	<br>
	<div class="col-sm-12">
		<div class="card text-center border-info">
			<div class="card-header border-info">
				<ul class="nav nav-pills card-header-pills justify-content-center">
					
					
				</ul>
			</div>
			<div class="card-body">
				
	<form action="fileUpload" enctype="multipart/form-data" method="post">
	<div class="mb-3 col-md-6 offset-md-3 mt-4">
	<input type="file" name="img" class="form-control">
	<div class="mb-3 col-md-4 offset-md-3 mt-4">
	<button type ="submit" class="btn btn-info">upload</button>
	
	<img src='<c:url value="resources/img/${imgname}"></c:url>'>
	
	
	</div>
	</div>
	</form>

</table>
				
			</div>
		</div>

	</div>



	<!-- Optional JavaScript -->
	<!-- jQuery first, then Popper.js, then Bootstrap JS -->
	<script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"
		integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN"
		crossorigin="anonymous"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js"
		integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q"
		crossorigin="anonymous"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js"
		integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl"
		crossorigin="anonymous"></script>
</body>
<jsp:include page="head_foot/footer.jsp" />

</html>