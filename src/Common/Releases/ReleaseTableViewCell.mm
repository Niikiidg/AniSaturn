//
//  ReleaseTableViewCell.m
//  AniAnglia
//
//  Created by Toilettrauma on 16.04.2025.
//

#import <Foundation/Foundation.h>
#import "ReleaseTableViewCell.h"
#import "LoadableView.h"
#import "AppColor.h"
#import "StringCvt.h"

@interface ReleaseTableViewCell ()
@property(nonatomic, retain) UIView* card_background_view;
@property(nonatomic, retain) LoadableImageView* image_view;
@property(nonatomic, retain) UILabel* title_label;
@property(nonatomic, retain) UILabel* description_label;
@property(nonatomic, retain) UILabel* ep_count_label;
@property(nonatomic, retain) UILabel* release_date_label;
@property(nonatomic, retain) UILabel* genres_label;
@property(nonatomic, retain) UILabel* rating_label;

@end

@implementation ReleaseTableViewCell

static const CGFloat RATING_BADGE_HEIGHT = 27;

+(NSString*)getIdentifier {
    return @"ReleaseTableViewCell";
}

+(UIColor*)getBadgeColor:(double)rating {
    if (rating >= 4) {
        return [UIColor systemGreenColor];
    }
    else if (rating >= 3) {
        return[UIColor systemOrangeColor];
    }
    else if (rating > 0) {
        return [UIColor systemRedColor];
    }
    else {
        return [UIColor systemGrayColor];
    }
}

-(instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuse_identifier {
    self = [super initWithStyle:style reuseIdentifier:reuse_identifier];
    
    [self setup];
    [self setupLayout];
    
    return self;
}

-(void)setup {
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    self.backgroundColor = [UIColor clearColor];
    self.contentView.backgroundColor = [UIColor clearColor];
    self.contentView.layoutMargins = UIEdgeInsetsMake(10, 18, 10, 18);

    _card_background_view = [UIView new];
    _card_background_view.layer.cornerRadius = 16;
    _card_background_view.layer.borderWidth = 1.0 / UIScreen.mainScreen.scale;
    _card_background_view.clipsToBounds = YES;

    _image_view = [LoadableImageView new];
    _image_view.layer.cornerRadius = 14;
    _image_view.clipsToBounds = YES;
    _image_view.contentMode = UIViewContentModeScaleAspectFill;
    _image_view.directionalLayoutMargins = NSDirectionalEdgeInsetsMake(10, 0, 10, 0);
    
    _title_label = [UILabel new];
    _title_label.numberOfLines = 2;
    _title_label.font = [UIFont systemFontOfSize:14.5 weight:UIFontWeightSemibold];
    _title_label.lineBreakMode = NSLineBreakByTruncatingTail;

    _ep_count_label = [UILabel new];
    _ep_count_label.font = [UIFont systemFontOfSize:12.5 weight:UIFontWeightSemibold];
    _ep_count_label.numberOfLines = 1;
    _release_date_label = [UILabel new];
    _release_date_label.font = [UIFont systemFontOfSize:11 weight:UIFontWeightMedium];
    _release_date_label.numberOfLines = 1;
    _release_date_label.hidden = YES;

    _genres_label = [UILabel new];
    _genres_label.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightMedium];
    _genres_label.numberOfLines = 2;
    _genres_label.lineBreakMode = NSLineBreakByTruncatingTail;

    _description_label = [UILabel new];
    _description_label.font = [UIFont systemFontOfSize:11.5 weight:UIFontWeightRegular];
    _description_label.numberOfLines = 2;
    _description_label.lineBreakMode = NSLineBreakByTruncatingTail;
    
    _rating_label = [UILabel new];
    _rating_label.layer.cornerRadius = 9;
    _rating_label.font = [UIFont systemFontOfSize:12 weight:UIFontWeightBold];
    _rating_label.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner | kCALayerMinXMaxYCorner;
    _rating_label.layer.masksToBounds = YES;
    _rating_label.textAlignment = NSTextAlignmentCenter;
    
    [self.contentView addSubview:_card_background_view];
    [self.contentView addSubview:_image_view];
    [self.contentView addSubview:_title_label];
    [self.contentView addSubview:_ep_count_label];
    [self.contentView addSubview:_release_date_label];
    [self.contentView addSubview:_genres_label];
    [self.contentView addSubview:_description_label];
    [_image_view addSubview:_rating_label];
    
    _card_background_view.translatesAutoresizingMaskIntoConstraints = NO;
    _image_view.translatesAutoresizingMaskIntoConstraints = NO;
    _title_label.translatesAutoresizingMaskIntoConstraints = NO;
    _ep_count_label.translatesAutoresizingMaskIntoConstraints = NO;
    _release_date_label.translatesAutoresizingMaskIntoConstraints = NO;
    _genres_label.translatesAutoresizingMaskIntoConstraints = NO;
    _description_label.translatesAutoresizingMaskIntoConstraints = NO;
    _rating_label.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [_card_background_view.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:6],
        [_card_background_view.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:8],
        [_card_background_view.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-8],
        [_card_background_view.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-6],

        [_image_view.centerYAnchor constraintEqualToAnchor:self.contentView.layoutMarginsGuide.centerYAnchor],
        [_image_view.leadingAnchor constraintEqualToAnchor:self.contentView.layoutMarginsGuide.leadingAnchor],
        [_image_view.heightAnchor constraintEqualToAnchor:self.contentView.layoutMarginsGuide.heightAnchor multiplier:0.93],
        [_image_view.widthAnchor constraintEqualToAnchor:_image_view.heightAnchor multiplier:(10. / 16)],
        
        [_title_label.topAnchor constraintEqualToAnchor:_image_view.topAnchor],
        [_title_label.leadingAnchor constraintEqualToAnchor:_image_view.trailingAnchor constant:15],
        [_title_label.trailingAnchor constraintLessThanOrEqualToAnchor:self.contentView.layoutMarginsGuide.trailingAnchor],
        
        [_ep_count_label.topAnchor constraintEqualToAnchor:_title_label.bottomAnchor constant:5],
        [_ep_count_label.leadingAnchor constraintEqualToAnchor:_title_label.leadingAnchor],
        [_ep_count_label.trailingAnchor constraintLessThanOrEqualToAnchor:self.contentView.layoutMarginsGuide.trailingAnchor],
        
        [_release_date_label.topAnchor constraintEqualToAnchor:_ep_count_label.bottomAnchor constant:3],
        [_release_date_label.leadingAnchor constraintEqualToAnchor:_title_label.leadingAnchor],
        [_release_date_label.trailingAnchor constraintLessThanOrEqualToAnchor:self.contentView.layoutMarginsGuide.trailingAnchor],
        
        [_genres_label.topAnchor constraintEqualToAnchor:_release_date_label.bottomAnchor constant:3],
        [_genres_label.leadingAnchor constraintEqualToAnchor:_title_label.leadingAnchor],
        [_genres_label.trailingAnchor constraintLessThanOrEqualToAnchor:self.contentView.layoutMarginsGuide.trailingAnchor],

        [_description_label.topAnchor constraintEqualToAnchor:_genres_label.bottomAnchor constant:4],
        [_description_label.leadingAnchor constraintEqualToAnchor:_title_label.leadingAnchor],
        [_description_label.trailingAnchor constraintLessThanOrEqualToAnchor:self.contentView.layoutMarginsGuide.trailingAnchor],
        [_description_label.bottomAnchor constraintLessThanOrEqualToAnchor:self.contentView.layoutMarginsGuide.bottomAnchor],
        
        [_rating_label.trailingAnchor constraintEqualToAnchor:_image_view.trailingAnchor],
        [_rating_label.heightAnchor constraintEqualToConstant:RATING_BADGE_HEIGHT],
        [_rating_label.widthAnchor constraintEqualToConstant:44],
        [_rating_label.bottomAnchor constraintEqualToAnchor:_image_view.bottomAnchor],
    ]];
}

-(void)setupLayout {
    _card_background_view.backgroundColor = [AppColorProvider foregroundColor1];
    _card_background_view.layer.borderColor = [AppColorProvider foregroundColor2].CGColor;
    _image_view.backgroundColor = [AppColorProvider foregroundColor1];
    _title_label.textColor = [AppColorProvider textColor];
    _description_label.textColor = [AppColorProvider textSecondaryColor];
    _ep_count_label.textColor = [AppColorProvider textSecondaryColor];
    _release_date_label.textColor = [AppColorProvider textSecondaryColor];
    _genres_label.textColor = [AppColorProvider primaryColor];
    _rating_label.textColor = [AppColorProvider textColor];
    _rating_label.backgroundColor = [UIColor systemGrayColor];
}

-(void)setImageUrl:(NSURL*)image_url {
    [_image_view tryLoadImageWithURL:image_url];
}
-(void)setTitle:(NSString*)title {
    _title_label.text = title;
}
-(void)setDescription:(NSString*)description; {
    _description_label.text = description;
}

-(void)setGenres:(NSString*)genres {
    NSString* value = [genres stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    _genres_label.text = value;
    _genres_label.hidden = value.length == 0;
}

-(void)setEpCount:(NSUInteger)ep_count totalEpCount:(NSUInteger)total_ep_count {
    NSString* total_episodes_count = total_ep_count != 0 ? [@(total_ep_count) stringValue] : @"?";
    _ep_count_label.text = [NSString stringWithFormat:@"%@: %@/%@", NSLocalizedString(@"app.release_search.ep_count.text", ""), [@(ep_count) stringValue], total_episodes_count];
    [_ep_count_label sizeToFit];
}

-(void)setReleaseDate:(NSString*)release_date {
    NSString* value = [release_date stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (value.length == 0) {
        _release_date_label.text = nil;
        _release_date_label.hidden = YES;
        return;
    }

    NSDate* date = nil;
    NSArray<NSString*>* formats = @[@"yyyy-MM-dd", @"yyyy-MM-dd'T'HH:mm:ssZZZZZ", @"yyyy-MM-dd'T'HH:mm:ss.SSSZZZZZ", @"dd.MM.yyyy"];
    for (NSString* format in formats) {
        NSDateFormatter* parser = [NSDateFormatter new];
        parser.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"en_US_POSIX"];
        parser.timeZone = [NSTimeZone timeZoneForSecondsFromGMT:0];
        parser.dateFormat = format;
        date = [parser dateFromString:value];
        if (date) break;
    }

    if (!date) {
        _release_date_label.text = value;
    } else {
        NSDateFormatter* formatter = [NSDateFormatter new];
        formatter.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"ru_RU"];
        formatter.timeZone = [NSTimeZone timeZoneForSecondsFromGMT:0];
        formatter.dateFormat = @"d MMMM yyyy";
        _release_date_label.text = [formatter stringFromDate:date];
    }
    _release_date_label.hidden = NO;
}

-(void)setRating:(double)rating {
    rating = round(rating * 10) / 10;
    _rating_label.text = [@(rating) stringValue];
    _rating_label.backgroundColor = [ReleaseTableViewCell getBadgeColor:rating];
}

@end
