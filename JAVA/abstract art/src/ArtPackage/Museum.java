package ArtPackage;

public class Museum {
    public static void main(String[] args) {

        Painting painting1 = new Painting("The Starry Night", "Vincent van Gogh", "A swirling night sky over a quiet village", "Oil");
        Painting painting2 = new Painting("Mona Lisa", "Leonardo da Vinci", "A portrait known for her enigmatic smile", "Oil");
        Painting painting3 = new Painting("Water Lilies", "Claude Monet", "Impressionist depiction of a flower garden pond", "Watercolor");

        Sculpture sculpture1 = new Sculpture("David", "Michelangelo", "Renaissance marble statue of the biblical hero", "Marble");
        Sculpture sculpture2 = new Sculpture("The Thinker", "Auguste Rodin", "A bronze figure deep in contemplation", "Bronze");

        painting1.viewArt();
        painting2.viewArt();
        painting3.viewArt();

        sculpture1.viewArt();
        sculpture2.viewArt();
    }
}