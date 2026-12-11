@interface ViewController : UIViewController
@property (nonatomic, strong) UILabel *subLabel
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.06 green:0.09 blue:0.16 alpha:1.0];

    // Título del canal
    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(20, 40, 280, 60)];
    titleLabel.text = @"Santi Juega y Aprende! Oficial";
    titleLabel.textColor = [UIColor whiteColor];
    titleLabel.font = [UIFont boldSystemFontOfSize:22];
    titleLabel.numberOfLines = 2;
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:titleLabel];

    // Subtítulo / Meta
    UILabel *subLabel = [[UILabel alloc] initWithFrame:CGRectMake(20, 105, 280, 30)];
    subLabel.text = @"¡Más de 4,000 suscriptores!";
    subLabel.textColor = [UIColor colorWithRed:0.22 green:0.74 blue:0.97 alpha:1.0];
    subLabel.font = [UIFont systemFontOfSize:15];
    subLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:subLabel];

    // Botón 1: Short del Metalófono
    UIButton *btnShort = [UIButton buttonWithType:UIButtonTypeSystem];
    btnShort.frame = CGRectMake(30, 160, 260, 50);
    btnShort.backgroundColor = [UIColor colorWithRed:0.93 green:0.26 blue:0.26 alpha:1.0];
    [btnShort setTitle:@"Ver Short del Metalófono (+200K)" forState:UIControlStateNormal];
    [btnShort setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    btnShort.layer.cornerRadius = 10;
    [btnShort addTarget:self action:@selector(openShort) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:btnShort];

    // Botón 2: Canal de Kick
    UIButton *btnKick = [UIButton buttonWithType:UIButtonTypeSystem];
    btnKick.frame = CGRectMake(30, 225, 260, 50);
    btnKick.backgroundColor = [UIColor colorWithRed:0.32 green:0.91 blue:0.09 alpha:1.0];
    [btnKick setTitle:@"Directos en Kick" forState:UIControlStateNormal];
    [btnKick setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    btnKick.layer.cornerRadius = 10;
    [btnKick addTarget:self action:@selector(openKick) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:btnKick];

    // Botón 3: Trivia rápida del canal
    UIButton *btnTrivia = [UIButton buttonWithType:UIButtonTypeSystem];
    btnTrivia.frame = CGRectMake(30, 290, 260, 50);
    btnTrivia.backgroundColor = [UIColor colorWithRed:0.23 green:0.51 blue:0.96 alpha:1.0];
    [btnTrivia setTitle:@"Dato Aleatorio del Canal" forState:UIControlStateNormal];
    [btnTrivia setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    btnTrivia.layer.cornerRadius = 10;
    [btnTrivia addTarget:self action:@selector(showFact) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:btnTrivia];
}

- (void)openShort {
    [[UIApplication sharedApplication] openURL:[NSURL URLWithString:@"https://youtube.com/shorts/j5_OG0iJcBA"]];
}

- (void)openKick {
    [[UIApplication sharedApplication] openURL:[NSURL URLWithString:@"https://kick.com/santi-juega-y-aprende"]];
}

- (void)showFact {
    UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Santi Juega y Aprende"
                                                    message:@"¡El Short del metalófono superó las 200,000 vistas y ya somos más de 4,000 en el canal!"
                                                   delegate:nil
                                          cancelButtonTitle:@"¡Genial!"
                                          otherButtonTitles:nil];
    [alert show];
}

@end
