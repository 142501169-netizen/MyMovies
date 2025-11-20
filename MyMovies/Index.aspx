<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="MyMovies.Index" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Carousel -->
    <div class="carousel">
        <div class="carousel-track">
            <div class="carousel-slide">
                <img src="images/Cars%20banner.jpg" />
            </div>
            <div class="carousel-slide">
                <img src="images/oppenheimer-banner-scaled.jpeg" />
            </div>
            <div class="carousel-slide">
                <img src="images/8%20mile%20banner.jpg" />
            </div>
        </div>
        <button class="carousel-prev" type="button">&#10094;</button>
        <button class="carousel-next" type="button">&#10095;</button>
    </div>

    <!-- Movie List -->
    <asp:DataList ID="DataList1" runat="server" 
        DataSourceID="SqlDataSource1" 
        RepeatColumns="4" 
        CellPadding="10" 
        CssClass="movie-grid" 
        OnItemCommand="DataList1_ItemCommand">

        <ItemTemplate>
            <!-- Whole card is wrapped in LinkButton -->
            <asp:LinkButton ID="lnkMovie" runat="server" 
                CommandName="ViewDetails" 
                CommandArgument='<%# Eval("MovieCode") %>' 
                CssClass="movie-card-link">
                
                <div class="movie-card">
                    <asp:Image ID="Image1" runat="server" 
                        ImageUrl='<%# Eval("Images") %>' 
                        CssClass="movie-image" />
                    
                    <div class="movie-info">
                        <h3><%# Eval("Title") %></h3>
                        <p><strong>Price:</strong> R<%# Eval("Price") %></p>
                        <p><strong>Duration:</strong> <%# Eval("Duration") %></p>
                        <p><strong>Release Date:</strong> <%# Eval("Release_Date", "{0:dd MMM yyyy}") %></p>
                        <p><strong>Rating:</strong> <%# Eval("Rating") %></p>
                        <p><strong>MovieCode:</strong> <%# Eval("MovieCode") %></p>
                    </div>
                </div>

            </asp:LinkButton>
        </ItemTemplate>
    </asp:DataList>

    <!-- SQL Data Source -->
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
        SelectCommand="SELECT [Id], [Title], [Price], [Duration], [Release Date] AS Release_Date, [Rating], [Images], [MovieCode] FROM [Table]">
    </asp:SqlDataSource>

</asp:Content>

