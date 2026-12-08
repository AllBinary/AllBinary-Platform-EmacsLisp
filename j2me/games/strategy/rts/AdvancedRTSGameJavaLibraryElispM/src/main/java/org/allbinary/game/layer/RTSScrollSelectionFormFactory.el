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

(defclass RTSScrollSelectionFormFactory (JObject)
  ())

(defun RTSScrollSelectionFormFactory.jnew_0 ()
  (let ((this (make-instance 'RTSScrollSelectionFormFactory)))
    (RTSScrollSelectionFormFactory.jinit_0 this)
    this))

(defun RTSScrollSelectionFormFactory.jinit_0 (this)
  this)

    
(defun RTSScrollSelectionFormFactory.jm_getInstance_2 (l_formLabel l_items)
  (let (l_basicColorFactory l_touchButtonLocationHelper l_displayInfo l_menuX l_width l_menuRectangle)
    (cl-block jreturn
        (setf l_basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf l_touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf l_menuX (JR.i32 (+ (slot-value (CommonButtons.jm_getInstance_0) 'f_STANDARD_BUTTON_SIZE) (jm_getColumnsRemainderHalf_0 l_touchButtonLocationHelper))))
        (setf l_width (JR.i32 (- (jm_getLastWidth_0 l_displayInfo) (JR.i32 (* l_menuX 2)))))
        (setf l_menuRectangle (Rectangle.jnew_3 (jm_createXY_2 (PointFactory.jm_getInstance_0) l_menuX 16) l_width (slot-value (CommonButtons.jm_getInstance_0) 'f_STANDARD_BUTTON_SIZE)))
        (cl-return-from jreturn (MultipleScrollSelectionHorizontalForm.jm_createForm_7 l_formLabel l_items l_menuRectangle (slot-value (FormTypeFactory.jm_getInstance_0) 'f_HORIZONTAL_FORM) 0 (slot-value l_basicColorFactory 'f_BLACK) (slot-value l_basicColorFactory 'f_WHITE))))))


(JR.classPackage "RTSScrollSelectionFormFactory" "org.allbinary.game.layer")

