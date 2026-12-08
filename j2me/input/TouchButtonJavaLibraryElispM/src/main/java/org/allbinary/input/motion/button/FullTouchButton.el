;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.input.motion.button

(defclass FullTouchButton (TouchButton)
  ())

    
(defun FullTouchButton.jm_createButton_6 (l_touchButtonInput l_touchButtonResource l_rawRectangle l_cellPosition l_xBorder l_yBorder)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FullTouchButton.jnew_7 l_touchButtonInput (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value l_touchButtonResource 'f_RESOURCE)) 0) (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value l_touchButtonResource 'f_HINT)) 0) l_rawRectangle l_cellPosition l_xBorder l_yBorder)))))

    
(defun FullTouchButton.jnew_7 (l_touchButtonInput l_animationInterface l_hintAnimationInterface l_rawRectangle l_cellPosition l_xBorder l_yBorder)
  (let ((this (make-instance 'FullTouchButton)))
    (FullTouchButton.jinit_7 this l_touchButtonInput l_animationInterface l_hintAnimationInterface l_rawRectangle l_cellPosition l_xBorder l_yBorder)
    this))

(defun FullTouchButton.jinit_7 (this l_touchButtonInput l_animationInterface l_hintAnimationInterface l_rawRectangle l_cellPosition l_xBorder l_yBorder)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButton" 7 this l_touchButtonInput l_animationInterface l_hintAnimationInterface l_rawRectangle l_cellPosition l_xBorder l_yBorder) nil)))
  this)

    
(unless (fboundp 'jm_updateRectangle_0) (cl-defgeneric jm_updateRectangle_0 (this)))
(cl-defmethod jm_updateRectangle_0 ((this FullTouchButton))
  (let (l_pointFactory l_x l_y l_point)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_pointFactory (PointFactory.jm_getInstance_0))
            (setf l_x (JR.i32 (* (jm_getWidth_0 (JR.lexicalField this 'f_rawRectangle)) (jm_getColumn_0 (JR.lexicalField this 'f_cellPositionP)))))
            (setf l_y (JR.i32 (* (jm_getHeight_0 (JR.lexicalField this 'f_rawRectangle)) (jm_getRow_0 (JR.lexicalField this 'f_cellPositionP)))))
            (setf (JR.lexicalField this 'f_rectangleP) (Rectangle.jnew_3 (jm_createXY_2 l_pointFactory l_x l_y) (JR.i32 (+ (jm_getWidth_0 (JR.lexicalField this 'f_rawRectangle)) (JR.i32 (* 2 (JR.lexicalField this 'f_xBorder))))) (JR.i32 (+ (jm_getHeight_0 (JR.lexicalField this 'f_rawRectangle)) (JR.i32 (* 2 (JR.lexicalField this 'f_yBorder)))))))
            (setf l_point (jm_getPoint_0 (JR.lexicalField this 'f_rectangleP)))
            (setf (JR.lexicalField this 'f_animationX) (JR.i32 (+ (jm_getX_0 l_point) (JR.lexicalField this 'f_xBorder))))
            (setf (JR.lexicalField this 'f_animationY) (JR.i32 (+ (jm_getY_0 l_point) (JR.lexicalField this 'f_yBorder))))
            (setf (JR.lexicalField this 'f_hintAnimationY) (ash (JR.i32 (- (JR.lexicalField this 'f_animationY) (jm_getHeight_0 (JR.lexicalField this 'f_rectangleP)))) (- (logand 1 31))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "updateRectangle" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "FullTouchButton" "TouchButton")


(JR.classPackage "FullTouchButton" "org.allbinary.input.motion.button")

