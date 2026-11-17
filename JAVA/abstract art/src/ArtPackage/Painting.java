package ArtPackage;

public class Painting extends Art{

    public String paintType;

    Painting(String title, String author, String description, String paintType) {
        this.title = title;
        this.author = author;
        this.description = description;
        this.paintType = paintType;
    }

    public void viewArt() {
        System.out.println("art title: " + this.title + "author: " + this.author + "description: " + this.description + "paintType: " + this.paintType);
    }
}
