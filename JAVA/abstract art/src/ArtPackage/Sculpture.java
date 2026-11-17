package ArtPackage;

public class Sculpture extends Art{

    public String material;


    Sculpture(String title, String author, String description, String material) {

        this.title = title;
        this.author = author;
        this.description = description;
        this.material = material;
    }


    public void viewArt() {
        System.out.println("art title: " + this.title + "author: " + this.author + "description: " + this.description + "material: " + this.material);

    }
}
