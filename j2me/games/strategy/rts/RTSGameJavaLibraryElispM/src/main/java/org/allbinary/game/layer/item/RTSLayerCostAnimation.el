;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer.item

(defclass RTSLayerCostAnimation (Animation)
  ((f_logUtil :initform nil)
   (f_primitiveLongUtil :initform nil)
   (f_DOLLAR :initform nil)
   (f_image :initform nil)
   (f_layerInterfaceFactoryInterface :initform nil)
   (f_myFontProcessor :initform nil)
   (f_costString :initform nil)
   (f_len :initform 0)
   (f_adjustedCostX :initform 0)
   (f_fontHeight :initform 0)))

(JR.registerInterfaces (quote RTSLayerCostAnimation) (quote (TechEventListenerInterface UpdateMyFontInterface )))

    
(defun RTSLayerCostAnimation.jnew_2 (l_image l_layerInterfaceFactoryInterface)
  (let ((this (make-instance 'RTSLayerCostAnimation)))
    (RTSLayerCostAnimation.jinit_2 this l_image l_layerInterfaceFactoryInterface)
    this))

(defun RTSLayerCostAnimation.jinit_2 (this l_image l_layerInterfaceFactoryInterface)
  (JR.superInit "Animation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 10000))
    (setf (slot-value this 'f_DOLLAR) "$")
    
    
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_costString) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_CHAR_ARRAY))
    
    
    (setf (slot-value this 'f_fontHeight) 0)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_image) l_image)
        (setf (JR.lexicalField this 'f_layerInterfaceFactoryInterface) l_layerInterfaceFactoryInterface)
        (jm_update_0 this)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this RTSLayerCostAnimation) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_fontHeight) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_adjustedCostX) (jm_stringWidth_1 l_font (JR.lexicalField this 'f_DOLLAR)))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this RTSLayerCostAnimation) l_event)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onTechEvent_1) (cl-defgeneric jm_onTechEvent_1 (this p1)))
(cl-defmethod jm_onTechEvent_1 ((this RTSLayerCostAnimation) l_event)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_update_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "onTechEvent" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this RTSLayerCostAnimation))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_len) 0)
        (setf (JR.lexicalField this 'f_costString) (jm_getCharArray_1 (JR.lexicalField this 'f_primitiveLongUtil) (jm_getCost_0 (JR.lexicalField this 'f_layerInterfaceFactoryInterface))))
        (setf (JR.lexicalField this 'f_len) (jm_getCurrentTotalDigits_0 (JR.lexicalField this 'f_primitiveLongUtil))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this RTSLayerCostAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_adjustedCostY l_xa)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (JR.superCall (quote Animation) (function jm_paintXY_3) this l_graphics l_x l_y)
        (setf l_adjustedCostY (JR.i32 (- (jm_getHeight_0 (JR.lexicalField this 'f_image)) (JR.lexicalField this 'f_fontHeight))))
        (setf l_xa (JR.i32 (+ l_x 2)))
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_DOLLAR) l_xa (JR.i32 (+ l_y l_adjustedCostY)) 0)
        (jm_drawChars_6 l_graphics (JR.lexicalField this 'f_costString) 0 (JR.lexicalField this 'f_len) (JR.i32 (+ l_x (JR.lexicalField this 'f_adjustedCostX))) (JR.i32 (+ l_y l_adjustedCostY)) 0)))))
(JR.inheritStatics "RTSLayerCostAnimation" "Animation")
(JR.inheritStatics "RTSLayerCostAnimation" "TechEventListenerInterface")
(JR.inheritStatics "RTSLayerCostAnimation" "UpdateMyFontInterface")


(JR.classPackage "RTSLayerCostAnimation" "org.allbinary.game.layer.item")

