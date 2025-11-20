<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Delete.aspx.cs" Inherits="MyMovies.Delet" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server" >
    <asp:Label ID="Label1" runat="server" Text="Delete"></asp:Label>
    <asp:TextBox ID="txtDelete" runat="server"></asp:TextBox>
    <asp:Button ID="Button1" runat="server" Text="Delete" OnClick="Button1_Click" />
    <asp:GridView style="color:black;" ID="GridView1" runat="server" AutoGenerateColumns="False"  DataKeyNames="Id" DataSourceID="SqlDataSource1" ForeColor="White">
        <Columns>
            <asp:BoundField DataField="Id" HeaderText="Id" ReadOnly="True" SortExpression="Id" />
            <asp:BoundField DataField="Title" HeaderText="Title" SortExpression="Title" />
            <asp:BoundField DataField="Price" HeaderText="Price" SortExpression="Price" />
            <asp:BoundField DataField="Duration" HeaderText="Duration" SortExpression="Duration" />
            <asp:BoundField DataField="Release_Date" HeaderText="Release_Date" SortExpression="Release_Date" />
            <asp:BoundField DataField="Rating" HeaderText="Rating" SortExpression="Rating" />
            <asp:BoundField DataField="Images" HeaderText="Images" SortExpression="Images" />
            <asp:BoundField DataField="MovieCode" HeaderText="MovieCode" SortExpression="MovieCode" />
        </Columns>
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM [Table] WHERE (MovieCode = @MovieCode)" InsertCommand="INSERT INTO [Table] ([Id], [Title], [Price], [Duration], [Release Date], [Rating], [Images], [MovieCode]) VALUES (@Id, @Title, @Price, @Duration, @Release_Date, @Rating, @Images, @MovieCode)" SelectCommand="SELECT [Id], [Title], [Price], [Duration], [Release Date] AS Release_Date, [Rating], [Images], [MovieCode] FROM [Table]" UpdateCommand="UPDATE [Table] SET [Title] = @Title, [Price] = @Price, [Duration] = @Duration, [Release Date] = @Release_Date, [Rating] = @Rating, [Images] = @Images, [MovieCode] = @MovieCode WHERE [Id] = @Id">
        <DeleteParameters>
            <asp:controlParameter ControlID="txtDelete" Name="MovieCode" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="Id" Type="Int32" />
            <asp:Parameter Name="Title" Type="String" />
            <asp:Parameter Name="Price" Type="String" />
            <asp:Parameter Name="Duration" Type="String" />
            <asp:Parameter Name="Release_Date" Type="String" />
            <asp:Parameter Name="Rating" Type="String" />
            <asp:Parameter Name="Images" Type="String" />
            <asp:Parameter Name="MovieCode" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="Title" Type="String" />
            <asp:Parameter Name="Price" Type="String" />
            <asp:Parameter Name="Duration" Type="String" />
            <asp:Parameter Name="Release_Date" Type="String" />
            <asp:Parameter Name="Rating" Type="String" />
            <asp:Parameter Name="Images" Type="String" />
            <asp:Parameter Name="MovieCode" Type="String" />
            <asp:Parameter Name="Id" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
