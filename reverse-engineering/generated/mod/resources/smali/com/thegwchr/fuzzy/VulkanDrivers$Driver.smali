.class final Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/VulkanDrivers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Driver"
.end annotation


# instance fields
.field final folder:Ljava/lang/String;

.field final library:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final version:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->folder:Ljava/lang/String;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->version:Ljava/lang/String;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->library:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method label()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->folder:Ljava/lang/String;

    const-string v1, "ns_catalog_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    :try_start_0
    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->name(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->version:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->name:Ljava/lang/String;

    return-object p0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->version:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
