<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>用户注册</title>
</head>
<body>
	<form action="Ex3_1_exp_reg_do.jsp" method="post">
		<table>
			<tr>
				<td align="right"><font color="red">*</font>用户名：</td>
				<td><input type="text" name="username"></td>
			</tr>
			<tr>
				<td align="right">中文名字：</td>
				<td><input type="text" name="cname"></td>
			</tr>
			<tr>
				<td align="right"><font color="red">*</font>英文名字：</td>
				<td><input type="text" name="ename"></td>
			</tr>
			<tr>
				<td align="right">性别：</td>
				<td>
					<input type="radio" name="sex" value="男" checked>男
					<input type="radio" name="sex" value="女">女
				</td>
			</tr>
			<tr>
				<td align="right"><font color="red">*</font>国家：</td>
				<td>
					<select name="country">
						<option value="中国">中国</option>
						<option value="美国">美国</option>
						<option value="日本">日本</option>
					</select>
				</td>
			</tr>
			<tr>
				<td align="right">省份：</td>
				<td>
					<select name="province">
						<option value="广东">广东</option>
						<option value="浙江">浙江</option>
						<option value="江苏">江苏</option>
					</select>
					城市：
					<select name="city">
						<option value="广州">广州</option>
						<option value="深圳">深圳</option>
						<option value="杭州">杭州</option>
					</select>
					其他(市)：<input type="text" name="otherCity">
				</td>
			</tr>
			<tr>
				<td align="right"><font color="red">*</font>密码：</td>
				<td><input type="password" name="password"></td>
			</tr>
			<tr>
				<td align="right"><font color="red">*</font>确认密码：</td>
				<td><input type="password" name="repwd"></td>
			</tr>
			<tr>
				<td align="right"><font color="red">*</font>找回密码的问题：</td>
				<td><input type="text" name="question"></td>
			</tr>
			<tr>
				<td align="right"><font color="red">*</font>回答：</td>
				<td><input type="text" name="answer"></td>
			</tr>
			<tr>
				<td align="right">办公电话：</td>
				<td>
					<input type="text" name="officeTel">
					<input type="radio" name="telFirst" value="办公电话">首选
				</td>
			</tr>
			<tr>
				<td align="right">个人电话：</td>
				<td>
					<input type="text" name="homeTel">
					<input type="radio" name="telFirst" value="个人电话">首选
				</td>
			</tr>
			<tr>
				<td align="right">手机：</td>
				<td>
					<input type="text" name="mobile">
					<input type="radio" name="telFirst" value="手机" checked>首选
				</td>
			</tr>
			<tr>
				<td align="right">个人邮箱：</td>
				<td>
					<input type="text" name="personalEmail">
					<input type="radio" name="emailFirst" value="个人邮箱" checked>首选
				</td>
			</tr>
			<tr>
				<td align="right">办公邮箱：</td>
				<td>
					<input type="text" name="officeEmail">
					<input type="radio" name="emailFirst" value="办公邮箱">首选
				</td>
			</tr>
			<tr>
				<td align="right"><font color="red">*</font>服务费/小时：</td>
				<td><input type="text" name="fee" value="0.0"> $</td>
			</tr>
			<tr>
				<td align="right">咨询时间：</td>
				<td>
					<select name="consultTime" size="3">
						<option value="工作日上午">工作日上午</option>
						<option value="工作日下午">工作日下午</option>
						<option value="周末">周末</option>
					</select>
					最佳的咨询回复时间
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<input type="submit" value="下一步">
				</td>
			</tr>
		</table>
	</form>
</body>
</html>
