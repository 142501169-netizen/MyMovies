<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Search.aspx.cs" Inherits="MyMovies.Search" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:DataList ID="DataList1" runat="server" BackColor="#FFFFCC" CellPadding="4" CellSpacing="2" DataSourceID="SqlDataSource1">
        <ItemTemplate>
            <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl='<%# Eval("Images") %>' />
            <br />
            Title:
            <asp:Label ID="TitleLabel" runat="server" Text='<%# Eval("Title") %>' />
            <br />
            Duration:
            <asp:Label ID="DurationLabel" runat="server" Text='<%# Eval("Duration") %>' />
            <br />
            Images:
            <asp:Label ID="ImagesLabel" runat="server" Text='<%# Eval("Images") %>' />
            <br />
<br />
        </ItemTemplate>
    </asp:DataList>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [Title], [Duration], [Images] FROM [Table] WHERE ([Title] LIKE '%' + @Title + '%')">
        <SelectParameters>
            <asp:SessionParameter Name="Title" SessionField="txtSearch" Type="String" />
        </SelectParameters>
</asp:SqlDataSource>
</asp:Content>
