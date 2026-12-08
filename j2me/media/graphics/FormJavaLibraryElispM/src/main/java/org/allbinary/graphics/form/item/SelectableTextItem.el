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
;;;; package org.allbinary.graphics.form.item

(defclass SelectableTextItem (ABTextItem)
  ())

    
(defun SelectableTextItem.jnew_5 (l_label l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'SelectableTextItem)))
    (SelectableTextItem.jinit_5 this l_label l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun SelectableTextItem.jinit_5 (this l_label l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ABTextItem" 5 this l_label l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor) nil)))
  this)

    
(unless (fboundp 'jm_isFocusable_0) (cl-defgeneric jm_isFocusable_0 (this)))
(cl-defmethod jm_isFocusable_0 ((this SelectableTextItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this SelectableTextItem) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_stringComponent)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_stringComponent (jm_getLabelStringComponent_0 this))
        (if (not (null l_stringComponent))
            (progn
            (jm_setColor_1 l_graphics (jm_intValue_0 (jm_getForegroundBasicColor_0 l_stringComponent)))))
        (jm_drawString_4 l_graphics (jm_getLabel_0 this) (JR.i32 (+ l_x 2)) l_y 0)))))
(JR.inheritStatics "SelectableTextItem" "ABTextItem")


(JR.classPackage "SelectableTextItem" "org.allbinary.graphics.form.item")

