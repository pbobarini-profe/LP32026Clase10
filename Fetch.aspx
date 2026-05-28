<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Fetch.aspx.cs" Inherits="LP32026Clase10.Fetch" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <p id="resultado"></p>
        <asp:Button ID="Button1" runat="server" OnClientClick="getHora();return false;" Text="Obtener Hora" />
        <br />
        <div>
            <ul id="listaDesordenada"></ul>
            <asp:Button ID="Button2" runat="server" Text="Traer Productos" OnClientClick="leerProductos(); return false;" />
            <br />
            <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
        </div>
    <script>
        async function getHora() {
            const response = await fetch('Fetch.aspx/GetDate',
                {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                    body: '{}'
                });
            const data = await response.json();
            document.getElementById('resultado').innerText = data.d;
            }
        async function leerProductos() {
                const response = await fetch('Fetch.aspx/GetProductos',
                {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                    body: '{}'
                });
            const data = await response.json();
            const listaDesordenada = document.getElementById('listaDesordenada');
            const productos = JSON.parse(data.d);
            productos.forEach(
                producto =>
                {
                const li = document.createElement('li');
                li.textContent = producto;
                listaDesordenada.appendChild(li);
                });
            }
    </script>
    </form>
    </body>
</html>
