;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form

(defclass PaintableForm (ABCustomForm)
  ((f_canvasStrings :initform nil)
   (f_rectangle :initform nil)
   (f_x :initform 0)
   (f_y :initform 0)
   (f_formType :initform nil)))

(defvar PaintableForm.jcell_NULL_PAINTABLE_FORM :jnone)
(defun PaintableForm.jstatic_NULL_PAINTABLE_FORM ()
  (when (eq PaintableForm.jcell_NULL_PAINTABLE_FORM :jnone) (setq PaintableForm.jcell_NULL_PAINTABLE_FORM nil) (setq PaintableForm.jcell_NULL_PAINTABLE_FORM (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  PaintableForm.jcell_NULL_PAINTABLE_FORM)
(defun PaintableForm.jset_NULL_PAINTABLE_FORM (value) (setq PaintableForm.jcell_NULL_PAINTABLE_FORM value))
(gv-define-simple-setter PaintableForm.jstatic_NULL_PAINTABLE_FORM PaintableForm.jset_NULL_PAINTABLE_FORM)

    
(defun PaintableForm.jm_getNullPaintableForm_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (PaintableForm.jstatic_NULL_PAINTABLE_FORM) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (PaintableForm.jstatic_NULL_PAINTABLE_FORM) (PaintableForm.jnew_4 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (JR.newArray nil 0) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))))
        (cl-return-from jreturn (PaintableForm.jstatic_NULL_PAINTABLE_FORM)))))

    
(defun PaintableForm.jnew_4 (l_title l_items l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'PaintableForm)))
    (PaintableForm.jinit_4 this l_title l_items l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun PaintableForm.jinit_4 (this l_title l_items l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ABCustomForm" 4 this l_title l_items l_backgroundBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_canvasStrings) (CanvasStrings.jm_getInstance_0))
    (setf (slot-value this 'f_rectangle) (RectangleFactory.jstatic_SINGLETON))
    
    
    (setf (slot-value this 'f_formType) (slot-value (FormTypeFactory.jm_getInstance_0) 'f_NULL_FORM_TYPE)) nil)
        (jm_setSelectedIndex_1 this 0)))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this PaintableForm) l_rectangle l_formType)
  (let (l_point)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rectangle) l_rectangle)
        (setf l_point (jm_getPoint_0 (JR.lexicalField this 'f_rectangle)))
        (setf (JR.lexicalField this 'f_x) (jm_getX_0 l_point))
        (setf (JR.lexicalField this 'f_y) (jm_getY_0 l_point))
        (setf (JR.lexicalField this 'f_formType) l_formType))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this PaintableForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWidth_0 (JR.lexicalField this 'f_rectangle))))))
(JR.inheritStatics "PaintableForm" "ABCustomForm")


(JR.classPackage "PaintableForm" "org.allbinary.graphics.form")

