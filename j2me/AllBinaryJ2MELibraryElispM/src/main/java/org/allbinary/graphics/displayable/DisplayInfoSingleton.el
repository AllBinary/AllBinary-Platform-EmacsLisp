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
;;;; package org.allbinary.graphics.displayable

(defclass DisplayInfoSingleton (JObject)
  ((f_logUtil :initform nil)
   (f_commonLabels :initform nil)
   (f_commonSeps :initform nil)
   (f_commonStrings :initform nil)
   (f_ORIENTATION :initform nil)
   (f_ADJUSTING_FOR_SCALING_IN_PORTRAIT :initform nil)
   (f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE :initform nil)
   (f_last :initform nil)
   (f_lastHalf :initform nil)
   (f_full :initform nil)
   (f_top :initform 0)
   (f_left :initform 0)
   (f_xOffset :initform 0)
   (f_yOffset :initform 0)
   (f_scaleLargestTo :initform 0.0)
   (f_WIDTH :initform 0)
   (f_HEIGHT :initform 0)
   (f_CUSTOM_WIDTH :initform 0)
   (f_CUSTOM_HEIGHT :initform 0)
   (f_scalableListener :initform nil)
   (f_displayRatio :initform 0.0)
   (f_ratio :initform 0.0)
   (f_SET_LAST_SIZE_METHOD_NAME :initform nil)
   (f_FULL_WIDTH :initform nil)
   (f_FULL_HEIGHT :initform nil)
   (f_LAST_WIDTH :initform nil)
   (f_LAST_HEIGHT :initform nil)
   (f_PORTRAIT :initform nil)
   (f_LANDSCAPE :initform nil)
   (f_displayChangeEvent :initform nil)
   (f_FIRE_METHOD_NAME :initform nil)
   (f_REASON :initform nil)
   (f_UPDATE_FROM_ORIENTATION_CHANGE :initform nil)
   (f_list :initform nil)
   (f_DISPLAY_INFO :initform nil)
   (f_FULL :initform nil)
   (f_LAST :initform nil)
   (f_LAST_HALF :initform nil)))

(defvar DisplayInfoSingleton.jcell_SINGLETON :jnone)
(defun DisplayInfoSingleton.jstatic_SINGLETON ()
  (when (eq DisplayInfoSingleton.jcell_SINGLETON :jnone) (setq DisplayInfoSingleton.jcell_SINGLETON nil) (setq DisplayInfoSingleton.jcell_SINGLETON (DisplayInfoSingleton.jnew_0)))
  DisplayInfoSingleton.jcell_SINGLETON)
(defun DisplayInfoSingleton.jset_SINGLETON (value) (setq DisplayInfoSingleton.jcell_SINGLETON value))
(gv-define-simple-setter DisplayInfoSingleton.jstatic_SINGLETON DisplayInfoSingleton.jset_SINGLETON)

    
(defun DisplayInfoSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DisplayInfoSingleton.jstatic_SINGLETON)))))

    
(defun DisplayInfoSingleton.jnew_0 ()
  (let ((this (make-instance 'DisplayInfoSingleton)))
    (DisplayInfoSingleton.jinit_0 this)
    this))

(defun DisplayInfoSingleton.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonLabels) (CommonLabels.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_ORIENTATION) "ORIENTATION")
    (setf (slot-value this 'f_ADJUSTING_FOR_SCALING_IN_PORTRAIT) "Adjusting for Scaling in portrait display ratio: ")
    (setf (slot-value this 'f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE) "Adjusting for Scaling in landscape display ratio: ")
    (setf (slot-value this 'f_last) (JR.tagArray "I" (JR.newArray 0 4)))
    (setf (slot-value this 'f_lastHalf) (JR.tagArray "I" (JR.newArray 0 4)))
    (setf (slot-value this 'f_full) (JR.tagArray "I" (JR.newArray 0 4)))
    
    
    
    
    
    (setf (slot-value this 'f_WIDTH) 0)
    (setf (slot-value this 'f_HEIGHT) 1)
    (setf (slot-value this 'f_CUSTOM_WIDTH) 2)
    (setf (slot-value this 'f_CUSTOM_HEIGHT) 3)
    (setf (slot-value this 'f_scalableListener) (BaseScalable.jnew_0))
    
    (setf (slot-value this 'f_ratio) 1.0)
    (setf (slot-value this 'f_SET_LAST_SIZE_METHOD_NAME) "setLastSize")
    (setf (slot-value this 'f_FULL_WIDTH) " FullWidth: ")
    (setf (slot-value this 'f_FULL_HEIGHT) " FullHeight: ")
    (setf (slot-value this 'f_LAST_WIDTH) "LastWidth: ")
    (setf (slot-value this 'f_LAST_HEIGHT) " LastHeight: ")
    (setf (slot-value this 'f_PORTRAIT) "Portrait")
    (setf (slot-value this 'f_LANDSCAPE) "Landscape")
    (setf (slot-value this 'f_displayChangeEvent) (DisplayChangeEvent.jnew_1 this))
    (setf (slot-value this 'f_FIRE_METHOD_NAME) "fire")
    (setf (slot-value this 'f_REASON) "reason: ")
    (setf (slot-value this 'f_UPDATE_FROM_ORIENTATION_CHANGE) "Updating from Orientation Change ")
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_DISPLAY_INFO) "Display Info: ")
    (setf (slot-value this 'f_FULL) "full")
    (setf (slot-value this 'f_LAST) "last")
    (setf (slot-value this 'f_LAST_HALF) "lastHalf")
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (length (JR.lexicalField this 'f_last)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_last) l_index) 0)
            (setf (aref (JR.lexicalField this 'f_lastHalf) l_index) 0)
            (setf (aref (JR.lexicalField this 'f_full) l_index) 0))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (setf (JR.lexicalField this 'f_scaleLargestTo) 640.0))
            (progn
            (setf (JR.lexicalField this 'f_scaleLargestTo) 1080.0)))))
  this)

    
(unless (fboundp 'jm_getLastHalf_0) (cl-defgeneric jm_getLastHalf_0 (this)))
(cl-defmethod jm_getLastHalf_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastHalf)))))

    
(unless (fboundp 'jm_getLast_0) (cl-defgeneric jm_getLast_0 (this)))
(cl-defmethod jm_getLast_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_last)))))

    
(unless (fboundp 'jm_getFull_0) (cl-defgeneric jm_getFull_0 (this)))
(cl-defmethod jm_getFull_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_full)))))

    
(unless (fboundp 'jm_getScaleLargestTo_0) (cl-defgeneric jm_getScaleLargestTo_0 (this)))
(cl-defmethod jm_getScaleLargestTo_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_scaleLargestTo)))))

    
(unless (fboundp 'jm_setScaleLargestTo_1) (cl-defgeneric jm_setScaleLargestTo_1 (this p1)))
(cl-defmethod jm_setScaleLargestTo_1 ((this DisplayInfoSingleton) l_scaleLargestTo)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scaleLargestTo) (float l_scaleLargestTo)))))

    
(unless (fboundp 'jm_setLastSize_3) (cl-defgeneric jm_setLastSize_3 (this p1 p2 p3)))
(cl-defmethod jm_setLastSize_3 ((this DisplayInfoSingleton) l_aLastWidth l_aLastHeight l_reason)
  (let ()
    (cl-block jreturn
        (if (or (/= (aref (JR.lexicalField this 'f_full) (JR.lexicalField this 'f_WIDTH)) l_aLastWidth) (/= (aref (JR.lexicalField this 'f_full) (JR.lexicalField this 'f_HEIGHT)) l_aLastHeight))
            (progn
            (jm_setLastSizeForce_3 this l_aLastWidth l_aLastHeight l_reason))))))

    
(unless (fboundp 'jm_setLastSizeForce_3) (cl-defgeneric jm_setLastSizeForce_3 (this p1 p2 p3)))
(cl-defmethod jm_setLastSizeForce_3 ((this DisplayInfoSingleton) l_aLastWidth l_aLastHeight l_reason)
  (let (l_stringMaker l_aFullWidth l_aFullHeight l_operatingSystemInterface)
    (cl-block jreturn
        (setf l_stringMaker (StringMaker.jnew_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) l_reason)) this (JR.lexicalField this 'f_SET_LAST_SIZE_METHOD_NAME))
        (setf l_aFullWidth l_aLastWidth)
        (setf l_aFullHeight l_aLastHeight)
        (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 l_stringMaker (JR.lexicalField this 'f_FULL_WIDTH)) l_aFullWidth) (JR.lexicalField this 'f_FULL_HEIGHT)) l_aFullHeight) (jm_toString_0 this))) this (JR.lexicalField this 'f_SET_LAST_SIZE_METHOD_NAME))
        (setf l_operatingSystemInterface (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0)))
        (if (jm_isOverScan_0 l_operatingSystemInterface)
            (progn
            (setf l_aLastWidth (JR.idiv (JR.i32 (* l_aLastWidth (jm_getOverScanXPercent_0 l_operatingSystemInterface))) 100))
            (setf l_aLastHeight (JR.idiv (JR.i32 (* l_aLastHeight (jm_getOverScanYPercent_0 l_operatingSystemInterface))) 100))))
        (if (jm_isScalable_0 l_operatingSystemInterface)
            (progn
            (if (jm_isPortraitWH_2 this l_aLastWidth l_aLastHeight)
                (progn
                (if (> (float l_aLastHeight) (JR.lexicalField this 'f_scaleLargestTo))
                    (progn
                    (setf (JR.lexicalField this 'f_displayRatio) (/ (JR.lexicalField this 'f_scaleLargestTo) (float l_aLastHeight)))
                    (setf (JR.lexicalField this 'f_ratio) (/ (float l_aLastHeight) (JR.lexicalField this 'f_scaleLargestTo)))
                    (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendfloat_1 (jm_append_1 l_stringMaker (JR.lexicalField this 'f_ADJUSTING_FOR_SCALING_IN_PORTRAIT)) (JR.lexicalField this 'f_displayRatio))) this (JR.lexicalField this 'f_SET_LAST_SIZE_METHOD_NAME))
                    (setf l_aLastWidth (JR.i32 (* (float l_aLastWidth) (JR.lexicalField this 'f_displayRatio))))
                    (setf l_aLastHeight (JR.i32 (* (float l_aLastHeight) (JR.lexicalField this 'f_displayRatio))))
                    (jm_scale_1 (JR.lexicalField this 'f_scalableListener) (JR.lexicalField this 'f_ratio)))
                    (progn
                    (setf (JR.lexicalField this 'f_ratio) 1.0)
                    (jm_scale_1 (JR.lexicalField this 'f_scalableListener) (JR.lexicalField this 'f_ratio)))))
                (progn
                (if (> (float l_aLastWidth) (JR.lexicalField this 'f_scaleLargestTo))
                    (progn
                    (setf (JR.lexicalField this 'f_displayRatio) (/ (JR.lexicalField this 'f_scaleLargestTo) (float l_aLastWidth)))
                    (setf (JR.lexicalField this 'f_ratio) (/ (float l_aLastWidth) (JR.lexicalField this 'f_scaleLargestTo)))
                    (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendfloat_1 (jm_append_1 l_stringMaker (JR.lexicalField this 'f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE)) (JR.lexicalField this 'f_displayRatio))) this (JR.lexicalField this 'f_SET_LAST_SIZE_METHOD_NAME))
                    (setf l_aLastWidth (JR.i32 (* (float l_aLastWidth) (JR.lexicalField this 'f_displayRatio))))
                    (setf l_aLastHeight (JR.i32 (* (float l_aLastHeight) (JR.lexicalField this 'f_displayRatio))))
                    (jm_scale_1 (JR.lexicalField this 'f_scalableListener) (JR.lexicalField this 'f_ratio)))
                    (progn
                    (setf (JR.lexicalField this 'f_ratio) 1.0)
                    (jm_scale_1 (JR.lexicalField this 'f_scalableListener) (JR.lexicalField this 'f_ratio))))))))
        (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 l_stringMaker (JR.lexicalField this 'f_LAST_WIDTH)) l_aLastWidth) (JR.lexicalField this 'f_LAST_HEIGHT)) l_aLastHeight)) this (JR.lexicalField this 'f_SET_LAST_SIZE_METHOD_NAME))
        (setf (JR.lexicalField this 'f_xOffset) (JR.i32 (- l_aFullWidth l_aLastWidth)))
        (setf (JR.lexicalField this 'f_yOffset) (JR.i32 (- l_aFullHeight l_aLastHeight)))
        (setf (JR.lexicalField this 'f_left) (jm_getLeft_1 (JR.lexicalField this 'f_scalableListener) (JR.lexicalField this 'f_xOffset)))
        (setf (JR.lexicalField this 'f_top) (jm_getTop_1 (JR.lexicalField this 'f_scalableListener) (JR.lexicalField this 'f_yOffset)))
        (setf (aref (JR.lexicalField this 'f_full) (JR.lexicalField this 'f_WIDTH)) l_aFullWidth)
        (setf (aref (JR.lexicalField this 'f_full) (JR.lexicalField this 'f_HEIGHT)) l_aFullHeight)
        (setf (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_WIDTH)) l_aLastWidth)
        (setf (aref (JR.lexicalField this 'f_lastHalf) (JR.lexicalField this 'f_WIDTH)) (ash (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_WIDTH)) (- (logand 1 31))))
        (setf (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_HEIGHT)) l_aLastHeight)
        (setf (aref (JR.lexicalField this 'f_lastHalf) (JR.lexicalField this 'f_HEIGHT)) (ash (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_HEIGHT)) (- (logand 1 31))))
        (jm_setCustom_3 (SWTJOGLProcessor.jm_getInstance_0) l_aLastWidth l_aLastHeight (JR.lexicalField this 'f_ratio))
        (jm_add_1 this (JR.lexicalField this 'f_SET_LAST_SIZE_METHOD_NAME)))))

    
(unless (fboundp 'jm_isPortraitWH_2) (cl-defgeneric jm_isPortraitWH_2 (this p1 p2)))
(cl-defmethod jm_isPortraitWH_2 ((this DisplayInfoSingleton) l_lastWidth l_lastHeight)
  (let ()
    (cl-block jreturn
        (if (> l_lastHeight l_lastWidth)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isPortrait_0) (cl-defgeneric jm_isPortrait_0 (this)))
(cl-defmethod jm_isPortrait_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isPortraitWH_2 this (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_WIDTH)) (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_HEIGHT)))))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this DisplayInfoSingleton) l_reason)
  (let (l_stringMaker)
    (cl-block jreturn
        (setf l_stringMaker (StringMaker.jnew_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker (JR.lexicalField this 'f_REASON)) l_reason)) this (JR.lexicalField this 'f_FIRE_METHOD_NAME))
        (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toStringAppend_1 this l_stringMaker) this (JR.lexicalField this 'f_FIRE_METHOD_NAME))
        (jm_add_1 (JR.lexicalField this 'f_list) l_reason))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (> (jm_size_0 (JR.lexicalField this 'f_list)) 0)
                (progn
                (jm_processForced_0 this)))
            (jm_clear_0 (JR.lexicalField this 'f_list))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_FIRE_METHOD_NAME) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processForced_0) (cl-defgeneric jm_processForced_0 (this)))
(cl-defmethod jm_processForced_0 ((this DisplayInfoSingleton))
  (let (l_swtJOGLProcessor)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_swtJOGLProcessor (SWTJOGLProcessor.jm_getInstance_0))
            (jm_clear_0 l_swtJOGLProcessor)
            (jm_fireEvent_1 (DisplayChangeEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_displayChangeEvent))
            (jm_fireEvent_1 (LastDisplayChangeEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_displayChangeEvent))
            (jm_onSurfaceChanged_0 l_swtJOGLProcessor)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_FIRE_METHOD_NAME) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this DisplayInfoSingleton) l_displayable l_reason)
  (let (l_aLastWidth l_aLastHeight l_aFullWidth l_aFullHeight l_stringMaker l_features l_openGLFeatureFactory l_operatingSystemInterface)
    (cl-block jreturn
        (setf l_aLastWidth (jm_getWidth_0 l_displayable))
        (setf l_aLastHeight (jm_getHeight_0 l_displayable))
        (setf l_aFullWidth l_aLastWidth)
        (setf l_aFullHeight l_aLastHeight)
        (setf l_stringMaker (StringMaker.jnew_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) l_reason) (JR.lexicalField this 'f_LAST_WIDTH)) l_aLastWidth) (JR.lexicalField this 'f_LAST_HEIGHT)) l_aLastHeight) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE)) (jm_toString_0 this))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
        (if (and (> l_aLastWidth 0) (> l_aLastHeight 0))
            (progn
            (setf l_features (Features.jm_getInstance_0))
            (setf l_openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
            (if (or (or (not (jm_isDefault_1 l_features (slot-value l_openGLFeatureFactory 'f_OPENGL))) (/= (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_WIDTH)) l_aLastWidth)) (/= (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_HEIGHT)) l_aLastHeight))
                (progn
                (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 l_stringMaker (JR.lexicalField this 'f_UPDATE_FROM_ORIENTATION_CHANGE))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
                (setf l_operatingSystemInterface (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0)))
                (if (jm_isOverScan_0 l_operatingSystemInterface)
                    (progn
                    (setf l_aLastWidth (JR.idiv (JR.i32 (* l_aLastWidth (jm_getOverScanXPercent_0 l_operatingSystemInterface))) 100))
                    (setf l_aLastHeight (JR.idiv (JR.i32 (* l_aLastHeight (jm_getOverScanYPercent_0 l_operatingSystemInterface))) 100))))
                (if (jm_isScalable_0 l_operatingSystemInterface)
                    (progn
                    (if (jm_isPortraitWH_2 this l_aLastWidth l_aLastHeight)
                        (progn
                        (if (> (float l_aLastHeight) (JR.lexicalField this 'f_scaleLargestTo))
                            (progn
                            (setf (JR.lexicalField this 'f_displayRatio) (/ (JR.lexicalField this 'f_scaleLargestTo) (float l_aLastHeight)))
                            (setf (JR.lexicalField this 'f_ratio) (/ (float l_aLastHeight) (JR.lexicalField this 'f_scaleLargestTo)))
                            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendfloat_1 (jm_append_1 l_stringMaker (JR.lexicalField this 'f_ADJUSTING_FOR_SCALING_IN_PORTRAIT)) (JR.lexicalField this 'f_displayRatio))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
                            (setf l_aLastWidth (JR.i32 (* (float l_aLastWidth) (JR.lexicalField this 'f_displayRatio))))
                            (setf l_aLastHeight (JR.i32 (* (float l_aLastHeight) (JR.lexicalField this 'f_displayRatio))))
                            (jm_scale_1 (JR.lexicalField this 'f_scalableListener) (JR.lexicalField this 'f_ratio)))
                            (progn
                            (setf (JR.lexicalField this 'f_ratio) 1.0)
                            (jm_scale_1 (JR.lexicalField this 'f_scalableListener) (JR.lexicalField this 'f_ratio)))))
                        (progn
                        (if (> (float l_aLastWidth) (JR.lexicalField this 'f_scaleLargestTo))
                            (progn
                            (setf (JR.lexicalField this 'f_displayRatio) (/ (JR.lexicalField this 'f_scaleLargestTo) (float l_aLastWidth)))
                            (setf (JR.lexicalField this 'f_ratio) (/ (float l_aLastWidth) (JR.lexicalField this 'f_scaleLargestTo)))
                            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendfloat_1 (jm_append_1 l_stringMaker (JR.lexicalField this 'f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE)) (JR.lexicalField this 'f_displayRatio))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
                            (setf l_aLastWidth (JR.i32 (* (float l_aLastWidth) (JR.lexicalField this 'f_displayRatio))))
                            (setf l_aLastHeight (JR.i32 (* (float l_aLastHeight) (JR.lexicalField this 'f_displayRatio))))
                            (jm_scale_1 (JR.lexicalField this 'f_scalableListener) (JR.lexicalField this 'f_ratio)))
                            (progn
                            (setf (JR.lexicalField this 'f_ratio) 1.0)
                            (jm_scale_1 (JR.lexicalField this 'f_scalableListener) (JR.lexicalField this 'f_ratio))))))))
                (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 l_stringMaker (JR.lexicalField this 'f_UPDATE_FROM_ORIENTATION_CHANGE)) (JR.lexicalField this 'f_LAST_WIDTH)) l_aLastWidth) (JR.lexicalField this 'f_LAST_HEIGHT)) l_aLastHeight)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
                (setf (JR.lexicalField this 'f_xOffset) (JR.i32 (- l_aFullWidth l_aLastWidth)))
                (setf (JR.lexicalField this 'f_yOffset) (JR.i32 (- l_aFullHeight l_aLastHeight)))
                (setf (JR.lexicalField this 'f_left) (jm_getLeft_1 (JR.lexicalField this 'f_scalableListener) (JR.lexicalField this 'f_xOffset)))
                (setf (JR.lexicalField this 'f_top) (jm_getTop_1 (JR.lexicalField this 'f_scalableListener) (JR.lexicalField this 'f_yOffset)))
                (setf (aref (JR.lexicalField this 'f_full) (JR.lexicalField this 'f_WIDTH)) l_aFullWidth)
                (setf (aref (JR.lexicalField this 'f_full) (JR.lexicalField this 'f_HEIGHT)) l_aFullHeight)
                (setf (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_WIDTH)) l_aLastWidth)
                (setf (aref (JR.lexicalField this 'f_lastHalf) (JR.lexicalField this 'f_WIDTH)) (ash (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_WIDTH)) (- (logand 1 31))))
                (setf (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_HEIGHT)) l_aLastHeight)
                (setf (aref (JR.lexicalField this 'f_lastHalf) (JR.lexicalField this 'f_HEIGHT)) (ash (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_HEIGHT)) (- (logand 1 31))))
                (jm_setCustom_3 (SWTJOGLProcessor.jm_getInstance_0) l_aLastWidth l_aLastHeight (JR.lexicalField this 'f_ratio))
                (jm_add_1 this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE)))))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this DisplayInfoSingleton))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (cl-return-from jreturn (jm_toStringAppend_1 this l_stringBuffer)))))

    
(unless (fboundp 'jm_toStringAppend_1) (cl-defgeneric jm_toStringAppend_1 (this p1)))
(cl-defmethod jm_toStringAppend_1 ((this DisplayInfoSingleton) l_stringBuffer)
  (let ()
    (cl-block jreturn
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_DISPLAY_INFO))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_FULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonLabels) 'f_WIDTH_LABEL))
        (jm_appendint_1 l_stringBuffer (aref (JR.lexicalField this 'f_full) (JR.lexicalField this 'f_WIDTH)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_FULL))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonLabels) 'f_HEIGHT_LABEL))
        (jm_appendint_1 l_stringBuffer (aref (JR.lexicalField this 'f_full) (JR.lexicalField this 'f_HEIGHT)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_LAST))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonLabels) 'f_WIDTH_LABEL))
        (jm_appendint_1 l_stringBuffer (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_WIDTH)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_LAST))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonLabels) 'f_HEIGHT_LABEL))
        (jm_appendint_1 l_stringBuffer (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_HEIGHT)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_LAST_HALF))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonLabels) 'f_WIDTH_LABEL))
        (jm_appendint_1 l_stringBuffer (aref (JR.lexicalField this 'f_lastHalf) (JR.lexicalField this 'f_WIDTH)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_LAST_HALF))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonLabels) 'f_HEIGHT_LABEL))
        (jm_appendint_1 l_stringBuffer (aref (JR.lexicalField this 'f_lastHalf) (JR.lexicalField this 'f_HEIGHT)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (if (jm_isPortrait_0 this) (JR.lexicalField this 'f_PORTRAIT) (JR.lexicalField this 'f_LANDSCAPE)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getTop_0) (cl-defgeneric jm_getTop_0 (this)))
(cl-defmethod jm_getTop_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_top)))))

    
(unless (fboundp 'jm_getLeft_0) (cl-defgeneric jm_getLeft_0 (this)))
(cl-defmethod jm_getLeft_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_left)))))

    
(unless (fboundp 'jm_getLastWidth_0) (cl-defgeneric jm_getLastWidth_0 (this)))
(cl-defmethod jm_getLastWidth_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_WIDTH))))))

    
(unless (fboundp 'jm_getLastHeight_0) (cl-defgeneric jm_getLastHeight_0 (this)))
(cl-defmethod jm_getLastHeight_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_HEIGHT))))))

    
(unless (fboundp 'jm_getLastHalfWidth_0) (cl-defgeneric jm_getLastHalfWidth_0 (this)))
(cl-defmethod jm_getLastHalfWidth_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_lastHalf) (JR.lexicalField this 'f_WIDTH))))))

    
(unless (fboundp 'jm_getLastHalfHeight_0) (cl-defgeneric jm_getLastHalfHeight_0 (this)))
(cl-defmethod jm_getLastHalfHeight_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_lastHalf) (JR.lexicalField this 'f_HEIGHT))))))

    
(unless (fboundp 'jm_getCustomLastWidth_0) (cl-defgeneric jm_getCustomLastWidth_0 (this)))
(cl-defmethod jm_getCustomLastWidth_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_CUSTOM_WIDTH))))))

    
(unless (fboundp 'jm_getCustomLastHeight_0) (cl-defgeneric jm_getCustomLastHeight_0 (this)))
(cl-defmethod jm_getCustomLastHeight_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_CUSTOM_HEIGHT))))))

    
(unless (fboundp 'jm_getRawLastWidth_0) (cl-defgeneric jm_getRawLastWidth_0 (this)))
(cl-defmethod jm_getRawLastWidth_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_WIDTH))))))

    
(unless (fboundp 'jm_getRawLastHeight_0) (cl-defgeneric jm_getRawLastHeight_0 (this)))
(cl-defmethod jm_getRawLastHeight_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_HEIGHT))))))

    
(unless (fboundp 'jm_setCustom_2) (cl-defgeneric jm_setCustom_2 (this p1 p2)))
(cl-defmethod jm_setCustom_2 ((this DisplayInfoSingleton) l_width l_height)
  (let ()
    (cl-block jreturn
        (setf (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_CUSTOM_WIDTH)) l_width)
        (setf (aref (JR.lexicalField this 'f_lastHalf) (JR.lexicalField this 'f_CUSTOM_WIDTH)) (ash (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_CUSTOM_WIDTH)) (- (logand 1 31))))
        (setf (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_CUSTOM_HEIGHT)) l_height)
        (setf (aref (JR.lexicalField this 'f_lastHalf) (JR.lexicalField this 'f_CUSTOM_HEIGHT)) (ash (aref (JR.lexicalField this 'f_last) (JR.lexicalField this 'f_CUSTOM_HEIGHT)) (- (logand 1 31)))))))

    
(unless (fboundp 'jm_setScalableListener_1) (cl-defgeneric jm_setScalableListener_1 (this p1)))
(cl-defmethod jm_setScalableListener_1 ((this DisplayInfoSingleton) l_scalableListener)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scalableListener) l_scalableListener))))

    
(unless (fboundp 'jm_getScalableListener_0) (cl-defgeneric jm_getScalableListener_0 (this)))
(cl-defmethod jm_getScalableListener_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_scalableListener)))))

    
(unless (fboundp 'jm_getRatio_0) (cl-defgeneric jm_getRatio_0 (this)))
(cl-defmethod jm_getRatio_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ratio)))))

    
(unless (fboundp 'jm_getDisplayRatio_0) (cl-defgeneric jm_getDisplayRatio_0 (this)))
(cl-defmethod jm_getDisplayRatio_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_displayRatio)))))

    
(unless (fboundp 'jm_setOffset_2) (cl-defgeneric jm_setOffset_2 (this p1 p2)))
(cl-defmethod jm_setOffset_2 ((this DisplayInfoSingleton) l_left l_top)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_left) l_left))))

    
(unless (fboundp 'jm_getxOffset_0) (cl-defgeneric jm_getxOffset_0 (this)))
(cl-defmethod jm_getxOffset_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_xOffset)))))

    
(unless (fboundp 'jm_getyOffset_0) (cl-defgeneric jm_getyOffset_0 (this)))
(cl-defmethod jm_getyOffset_0 ((this DisplayInfoSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_yOffset)))))


(JR.classPackage "DisplayInfoSingleton" "org.allbinary.graphics.displayable")

