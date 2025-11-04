//
//  segmentView.swift
//  Baby_JournalApp
//
//  Created by Silstone on 02/04/21.
//

import UIKit

class segmentView: UISegmentedControl {
      
      override func layoutSubviews(){
        super.layoutSubviews()
        
        let segmentStringSelected: [NSAttributedString.Key : Any] = [
//          NSAttributedString.Key.font : UIFont.fontActionLabel(ofSize: 14.0),
          NSAttributedString.Key.foregroundColor : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)

        ]
        
        let segmentStringHighlited: [NSAttributedString.Key : Any] = [
//          NSAttributedString.Key.font : UIFont.fontActionLabel(ofSize: 14.0),
          NSAttributedString.Key.foregroundColor : #colorLiteral(red: 0.5803921569, green: 0.5803921569, blue: 0.5803921569, alpha: 1)
        ]
        
        setTitleTextAttributes(segmentStringHighlited, for: .normal)
        setTitleTextAttributes(segmentStringSelected, for: .selected)
        setTitleTextAttributes(segmentStringHighlited, for: .highlighted)
        
        layer.masksToBounds = true
        
        if #available(iOS 13.0, *) {
          selectedSegmentTintColor = #colorLiteral(red: 0.7098039216, green: 0.8, blue: 0.231372549, alpha: 1)
        } else {
          tintColor = #colorLiteral(red: 0.7098039216, green: 0.8, blue: 0.231372549, alpha: 1)
        }
        
        backgroundColor = #colorLiteral(red: 0.9191747308, green: 0.9334954619, blue: 0.9506797194, alpha: 1)
        
        //corner radius
        let cornerRadius = bounds.height / 2
        let maskedCorners: CACornerMask = [.layerMinXMinYCorner, .layerMinXMaxYCorner, .layerMaxXMinYCorner, .layerMaxXMaxYCorner]
        //background
        clipsToBounds = true
        layer.cornerRadius = cornerRadius
        layer.maskedCorners = maskedCorners

        let foregroundIndex = numberOfSegments
        if subviews.indices.contains(foregroundIndex),
          let foregroundImageView = subviews[foregroundIndex] as? UIImageView {
          foregroundImageView.image = UIImage()
          foregroundImageView.clipsToBounds = true
          foregroundImageView.layer.masksToBounds = true
          foregroundImageView.backgroundColor = #colorLiteral(red: 0.7098039216, green: 0.8, blue: 0.231372549, alpha: 1)
          
          foregroundImageView.layer.cornerRadius = bounds.height / 2 + 5
          foregroundImageView.layer.maskedCorners = maskedCorners
        }
      }
      
      override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        return false
      }
      
    }
    /*
    // Only override draw() if you perform custom drawing.
    // An empty implementation adversely affects performance during animation.
    override func draw(_ rect: CGRect) {
        // Drawing code
    }
    */


