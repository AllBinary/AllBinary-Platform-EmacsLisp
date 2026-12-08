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
;;;; package org.allbinary.game.displayable.canvas

(defclass MyFormUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_popupMenuRectangle :initform nil)))

(defvar MyFormUtil.jcell_instance :jnone)
(defun MyFormUtil.jstatic_instance ()
  (when (eq MyFormUtil.jcell_instance :jnone) (setq MyFormUtil.jcell_instance nil) (setq MyFormUtil.jcell_instance (MyFormUtil.jnew_0)))
  MyFormUtil.jcell_instance)
(defun MyFormUtil.jset_instance (value) (setq MyFormUtil.jcell_instance value))
(gv-define-simple-setter MyFormUtil.jstatic_instance MyFormUtil.jset_instance)

(defun MyFormUtil.jnew_0 ()
  (let ((this (make-instance 'MyFormUtil)))
    (MyFormUtil.jinit_0 this)
    this))

(defun MyFormUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_popupMenuRectangle) (RectangleFactory.jstatic_SINGLETON))
  this)

    
(defun MyFormUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MyFormUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this MyFormUtil) l_graphics)
  (let (l_font l_displayInfo l_features l_isOpenGL l_TOTAL_CHAR_WIDTH l_width l_pointFactory)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf l_features (Features.jm_getInstance_0))
        (setf l_isOpenGL (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL)))
        (setf l_TOTAL_CHAR_WIDTH (if (and (jm_isJOGL_0 (SWTJOGLProcessor.jm_getInstance_0)) l_isOpenGL) 2 3))
        (setf l_width (MyFontProcessor.jm_defaultStringWidth_2 l_font l_TOTAL_CHAR_WIDTH))
        (setf l_pointFactory (PointFactory.jm_getInstance_0))
        (if (< (jm_getLastHeight_0 l_displayInfo) 320)
            (progn
            (setf (JR.lexicalField this 'f_popupMenuRectangle) (Rectangle.jnew_3 (jm_createXY_2 l_pointFactory 0 25) l_width (JR.i32 (+ (JR.i32 (* (jm_getHeight_0 l_font) 4)) 2)))))
            (progn
            (setf (JR.lexicalField this 'f_popupMenuRectangle) (Rectangle.jnew_3 (jm_createXY_2 l_pointFactory 0 (JR.i32 (- (jm_getLastHalfHeight_0 l_displayInfo) 70))) l_width (JR.i32 (* (jm_getHeight_0 l_font) 5)))))))))

    
(unless (fboundp 'jm_getPopupMenuRectangle_0) (cl-defgeneric jm_getPopupMenuRectangle_0 (this)))
(cl-defmethod jm_getPopupMenuRectangle_0 ((this MyFormUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_popupMenuRectangle)))))


(JR.classPackage "MyFormUtil" "org.allbinary.game.displayable.canvas")

