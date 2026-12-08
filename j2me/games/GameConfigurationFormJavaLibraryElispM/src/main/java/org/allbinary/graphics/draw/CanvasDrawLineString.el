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
;;;; package org.allbinary.graphics.draw

(defclass CanvasDrawLineString (JObject)
  ((f_drawStringUtil :initform nil)
   (f_myFontProcessor :initform nil)
   (f_x :initform 0)
   (f_y :initform 0)
   (f_fontHeight :initform 0)))

(JR.registerInterfaces (quote CanvasDrawLineString) (quote (UpdateMyFontInterface )))

(defvar CanvasDrawLineString.jcell_NULL_CANVAS_DRAW_LINE_STRING :jnone)
(defun CanvasDrawLineString.jstatic_NULL_CANVAS_DRAW_LINE_STRING ()
  (when (eq CanvasDrawLineString.jcell_NULL_CANVAS_DRAW_LINE_STRING :jnone) (setq CanvasDrawLineString.jcell_NULL_CANVAS_DRAW_LINE_STRING nil) (setq CanvasDrawLineString.jcell_NULL_CANVAS_DRAW_LINE_STRING (CanvasDrawLineString.jnew_2 0 0)))
  CanvasDrawLineString.jcell_NULL_CANVAS_DRAW_LINE_STRING)
(defun CanvasDrawLineString.jset_NULL_CANVAS_DRAW_LINE_STRING (value) (setq CanvasDrawLineString.jcell_NULL_CANVAS_DRAW_LINE_STRING value))
(gv-define-simple-setter CanvasDrawLineString.jstatic_NULL_CANVAS_DRAW_LINE_STRING CanvasDrawLineString.jset_NULL_CANVAS_DRAW_LINE_STRING)

    
(defun CanvasDrawLineString.jnew_2 (l_x l_y)
  (let ((this (make-instance 'CanvasDrawLineString)))
    (CanvasDrawLineString.jinit_2 this l_x l_y)
    this))

(defun CanvasDrawLineString.jinit_2 (this l_x l_y)
    (setf (slot-value this 'f_drawStringUtil) (DrawStringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    
    
    (setf (slot-value this 'f_fontHeight) 0)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_x) l_x)
        (setf (JR.lexicalField this 'f_y) l_y)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this CanvasDrawLineString) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_fontHeight) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_paint_3) (cl-defgeneric jm_paint_3 (this p1 p2 p3)))
(cl-defmethod jm_paint_3 ((this CanvasDrawLineString) l_graphics l_string l_line)
  (let ()
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_drawCenterString_6 (JR.lexicalField this 'f_drawStringUtil) l_graphics l_string 0 (length l_string) (JR.lexicalField this 'f_x) (JR.i32 (+ (JR.lexicalField this 'f_y) (JR.i32 (* l_line (JR.lexicalField this 'f_fontHeight)))))))))
(JR.inheritStatics "CanvasDrawLineString" "UpdateMyFontInterface")


(JR.classPackage "CanvasDrawLineString" "org.allbinary.graphics.draw")

