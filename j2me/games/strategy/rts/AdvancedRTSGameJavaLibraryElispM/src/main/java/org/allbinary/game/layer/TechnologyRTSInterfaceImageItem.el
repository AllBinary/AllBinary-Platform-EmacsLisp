;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass TechnologyRTSInterfaceImageItem (ABCustomImageItem)
  ((f_rtsInterface :initform nil)
   (f_primitiveLongUtil :initform nil)
   (f_LEVEL :initform nil)
   (f_COST :initform nil)
   (f_DOLLAR :initform nil)
   (f_myFontProcessor :initform nil)
   (f_costString :initform nil)
   (f_costLength :initform 0)
   (f_levelString :initform nil)
   (f_levelLength :initform 0)
   (f_adjustedCostLabelY :initform 0)
   (f_adjustedCostX :initform 0)
   (f_adjustedCostY :initform 0)
   (f_adjustedLevelX :initform 0)
   (f_adjustedLevelY :initform 0)))

(JR.registerInterfaces (quote TechnologyRTSInterfaceImageItem) (quote (UpdateMyFontInterface )))

    
(defun TechnologyRTSInterfaceImageItem.jnew_6 (l_label l_img l_layout l_altText l_basicColor l_rtsInterface)
  (let ((this (make-instance 'TechnologyRTSInterfaceImageItem)))
    (TechnologyRTSInterfaceImageItem.jinit_6 this l_label l_img l_layout l_altText l_basicColor l_rtsInterface)
    this))

(defun TechnologyRTSInterfaceImageItem.jinit_6 (this l_label l_img l_layout l_altText l_basicColor l_rtsInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ABCustomImageItem" 6 this l_label l_img l_layout l_altText l_basicColor 0)
    
    (setf (slot-value this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 10000))
    (setf (slot-value this 'f_LEVEL) "Level")
    (setf (slot-value this 'f_COST) "Cost")
    (setf (slot-value this 'f_DOLLAR) "$")
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_costString) (jm_getZeroCharArray_0 (CharArrayFactory.jm_getInstance_0)))
    
    (setf (slot-value this 'f_levelString) (jm_getZeroCharArray_0 (CharArrayFactory.jm_getInstance_0)))
    
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_rtsInterface) l_rtsInterface)
        (jm_update_0 this)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this TechnologyRTSInterfaceImageItem) l_graphics)
  (let (l_font l_fontHeight l_imageHeight l_image)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf l_fontHeight (jm_getHeight_0 l_font))
        (setf l_imageHeight 0)
        (setf l_image (jm_getImage_0 this))
        (if (not (eq l_image (NullImage.jstatic_NULL_IMAGE)))
            (progn
            (setf l_imageHeight (jm_getHeight_0 l_image))))
        (setf (JR.lexicalField this 'f_adjustedCostLabelY) (JR.i32 (- (JR.i32 (+ (JR.i32 (- (JR.lexicalField this 'f_yOffset))) l_imageHeight)) (JR.i32 (* 3 l_fontHeight)))))
        (setf (JR.lexicalField this 'f_adjustedCostY) (JR.i32 (- (JR.i32 (+ (JR.i32 (- (JR.lexicalField this 'f_yOffset))) l_imageHeight)) (JR.i32 (* 2 l_fontHeight)))))
        (setf (JR.lexicalField this 'f_adjustedCostX) (JR.i32 (+ 2 (JR.i32 (* (length (JR.lexicalField this 'f_DOLLAR)) (JR.i32 (- l_fontHeight 1)))))))
        (setf (JR.lexicalField this 'f_adjustedLevelY) (JR.i32 (- (JR.i32 (+ (JR.i32 (- (JR.lexicalField this 'f_yOffset))) l_imageHeight)) l_fontHeight)))
        (setf (JR.lexicalField this 'f_adjustedLevelX) (JR.i32 (+ 2 (JR.i32 (* (length (JR.lexicalField this 'f_LEVEL)) (JR.i32 (- l_fontHeight 1)))))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_getRtsInterface_0) (cl-defgeneric jm_getRtsInterface_0 (this)))
(cl-defmethod jm_getRtsInterface_0 ((this TechnologyRTSInterfaceImageItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rtsInterface)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this TechnologyRTSInterfaceImageItem))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_costString) (jm_getCharArray_1 (JR.lexicalField this 'f_primitiveLongUtil) (jm_getUpgradeCost_0 (jm_getRtsInterface_0 this))))
        (setf (JR.lexicalField this 'f_levelString) (jm_getCharArray_1 (JR.lexicalField this 'f_primitiveLongUtil) (jm_getLevel_0 (jm_getRtsInterface_0 this)))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this TechnologyRTSInterfaceImageItem) l_graphics l_x l_y)
  (let (l_xa)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (JR.superCall (quote ABCustomImageItem) (function jm_paintXY_3) this l_graphics l_x l_y)
        (setf l_xa (JR.i32 (+ l_x 2)))
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_COST) l_xa (JR.i32 (+ l_y (JR.lexicalField this 'f_adjustedCostLabelY))) 0)
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_DOLLAR) l_xa (JR.i32 (+ l_y (JR.lexicalField this 'f_adjustedCostY))) 0)
        (jm_drawChars_6 l_graphics (JR.lexicalField this 'f_costString) 0 (JR.lexicalField this 'f_costLength) (JR.i32 (+ l_x (JR.lexicalField this 'f_adjustedCostX))) (JR.i32 (+ l_y (JR.lexicalField this 'f_adjustedCostY))) 0)
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_LEVEL) l_xa (JR.i32 (+ l_y (JR.lexicalField this 'f_adjustedLevelY))) 0)
        (jm_drawChars_6 l_graphics (JR.lexicalField this 'f_levelString) 0 (JR.lexicalField this 'f_levelLength) (JR.i32 (+ l_x (JR.lexicalField this 'f_adjustedLevelX))) (JR.i32 (+ l_y (JR.lexicalField this 'f_adjustedLevelY))) 0))))
(JR.inheritStatics "TechnologyRTSInterfaceImageItem" "ABCustomImageItem")
(JR.inheritStatics "TechnologyRTSInterfaceImageItem" "UpdateMyFontInterface")


(JR.classPackage "TechnologyRTSInterfaceImageItem" "org.allbinary.game.layer")

