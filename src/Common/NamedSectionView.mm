//
//  NamedSectionView.m
//  AniAnglia
//
//  Created by Toilettrauma on 10.06.2025.
//

#import <Foundation/Foundation.h>
#import "NamedSectionView.h"
#import "AppColor.h"

@interface NamedSectionView ()
@property(nonatomic, retain) NSString* name;
@property(nonatomic, retain) UILabel* name_label;
@property(nonatomic, retain) UIView* discover_accent_view;
@property(nonatomic, retain) NSLayoutConstraint* name_leading_constraint;
@property(nonatomic, retain) UIButton* show_all_button;
// maybe change to weak
@property(nonatomic, retain) UIView* view;
@property(nonatomic, copy) void(^show_all_handler)(void);

@end

@implementation NamedSectionView

-(instancetype)initWithName:(NSString *)name {
    self = [super init];
    
    _name = name;

    [self setup];
    [self setupLayout];
    
    return self;
}

-(instancetype)initWithName:(NSString*)name view:(UIView*)view {
    self = [self initWithName:name];
    
    [self setView:view];
    
    return self;
}
-(instancetype)initWithName:(NSString*)name viewController:(UIViewController*)view_controller {
    return [self initWithName:name view:view_controller.view];
}

-(void)setup {
    _name_label = [UILabel new];
    _name_label.text = _name;
    _name_label.font = [UIFont systemFontOfSize:20 weight:UIFontWeightSemibold];
    _discover_accent_view = [UIView new];
    _discover_accent_view.layer.cornerRadius = 1.5;
    _discover_accent_view.hidden = YES;

    _show_all_button = [UIButton new];
    _show_all_button.titleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
    _show_all_button.contentEdgeInsets = UIEdgeInsetsMake(5, 10, 5, 10);
    _show_all_button.layer.cornerRadius = 10;
    _show_all_button.layer.borderWidth = 1.0 / UIScreen.mainScreen.scale;
    [_show_all_button setTitle:NSLocalizedString(@"app.common.named_section.show_all", "") forState:UIControlStateNormal];
    [_show_all_button addTarget:self action:@selector(onShowAllButtonPressed:) forControlEvents:UIControlEventTouchUpInside];
    
    [self addSubview:_discover_accent_view];
    [self addSubview:_name_label];
    [self addSubview:_show_all_button];
    
    _discover_accent_view.translatesAutoresizingMaskIntoConstraints = NO;
    _name_label.translatesAutoresizingMaskIntoConstraints = NO;
    _show_all_button.translatesAutoresizingMaskIntoConstraints = NO;
    _name_leading_constraint = [_name_label.leadingAnchor constraintEqualToAnchor:self.layoutMarginsGuide.leadingAnchor];
    [NSLayoutConstraint activateConstraints:@[
        [_discover_accent_view.leadingAnchor constraintEqualToAnchor:self.layoutMarginsGuide.leadingAnchor],
        [_discover_accent_view.centerYAnchor constraintEqualToAnchor:_name_label.centerYAnchor],
        [_discover_accent_view.widthAnchor constraintEqualToConstant:3],
        [_discover_accent_view.heightAnchor constraintEqualToConstant:18],
        [_name_label.topAnchor constraintEqualToAnchor:self.layoutMarginsGuide.topAnchor],
        _name_leading_constraint,
        [_name_label.trailingAnchor constraintLessThanOrEqualToAnchor:self.layoutMarginsGuide.trailingAnchor],
        [_name_label.bottomAnchor constraintLessThanOrEqualToAnchor:self.layoutMarginsGuide.bottomAnchor],
        
        [_show_all_button.topAnchor constraintEqualToAnchor:self.layoutMarginsGuide.topAnchor],
        [_show_all_button.leadingAnchor constraintGreaterThanOrEqualToAnchor:_name_label.trailingAnchor constant:12],
        [_show_all_button.trailingAnchor constraintEqualToAnchor:self.layoutMarginsGuide.trailingAnchor],
        [_show_all_button.bottomAnchor constraintEqualToAnchor:_name_label.bottomAnchor],
    ]];
    
    _show_all_button.hidden = YES;
}

-(void)setupLayout {
    self.backgroundColor = [AppColorProvider backgroundColor];
    _name_label.textColor = [AppColorProvider textColor];
    _discover_accent_view.backgroundColor = [AppColorProvider primaryColor];
    _show_all_button.backgroundColor = [AppColorProvider foregroundColor1];
    _show_all_button.layer.borderColor = [AppColorProvider foregroundColor2].CGColor;
    [_show_all_button setTitleColor:[AppColorProvider primaryColor] forState:UIControlStateNormal];
}

-(void)setupShowAllButtonLayout {
    
}

-(void)setDiscoverStyleEnabled:(BOOL)enabled {
    _discover_accent_view.hidden = !enabled;
    _name_leading_constraint.constant = enabled ? 12 : 0;
    _name_label.font = enabled ? [UIFont systemFontOfSize:19 weight:UIFontWeightBold] : [UIFont systemFontOfSize:20 weight:UIFontWeightSemibold];
}

-(void)setView:(UIView*)view {
    if (_view) {
        [_view removeFromSuperview];
    }
    _view = view;
    
    [self addSubview:_view];
    
    _view.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [_view.topAnchor constraintEqualToAnchor:_name_label.bottomAnchor constant:10],
        [_view.leadingAnchor constraintEqualToAnchor:self.layoutMarginsGuide.leadingAnchor],
        [_view.trailingAnchor constraintEqualToAnchor:self.layoutMarginsGuide.trailingAnchor],
        [_view.bottomAnchor constraintEqualToAnchor:self.layoutMarginsGuide.bottomAnchor],
    ]];
}

-(void)setShowAllButtonEnabled:(BOOL)enabled {
    _show_all_button.hidden = !enabled;
}

-(void)setShowAllHandler:(void(^)(void))handler {
    _show_all_handler = handler;
}

-(IBAction)onShowAllButtonPressed:(UIButton*)sender {
    if (_show_all_handler) {
        _show_all_handler();
    }
}

@end
