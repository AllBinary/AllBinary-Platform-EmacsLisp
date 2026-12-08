;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form.item

(defclass ABTextFieldItem (ABTextItem)
  ((f_font :initform nil)))

    
(defun ABTextFieldItem.jnew_10 (l_canvas l_visitor l_label l_value l_maxSize l_layout l_altText l_font l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'ABTextFieldItem)))
    (ABTextFieldItem.jinit_10 this l_canvas l_visitor l_label l_value l_maxSize l_layout l_altText l_font l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun ABTextFieldItem.jinit_10 (this l_canvas l_visitor l_label l_value l_maxSize l_layout l_altText l_font l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ABTextItem" 5 this l_label l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
     nil)
        (setf (JR.lexicalField this 'f_font) l_font)))
  this)

    
(unless (fboundp 'jm_getLabel_0) (cl-defgeneric jm_getLabel_0 (this)))
(cl-defmethod jm_getLabel_0 ((this ABTextFieldItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_setLabel_1) (cl-defgeneric jm_setLabel_1 (this p1)))
(cl-defmethod jm_setLabel_1 ((this ABTextFieldItem) l_label)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getString_0) (cl-defgeneric jm_getString_0 (this)))
(cl-defmethod jm_getString_0 ((this ABTextFieldItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_setString_1) (cl-defgeneric jm_setString_1 (this p1)))
(cl-defmethod jm_setString_1 ((this ABTextFieldItem) l_string)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setFocus_1) (cl-defgeneric jm_setFocus_1 (this p1)))
(cl-defmethod jm_setFocus_1 ((this ABTextFieldItem) l_state)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getFontHeight_0) (cl-defgeneric jm_getFontHeight_0 (this)))
(cl-defmethod jm_getFontHeight_0 ((this ABTextFieldItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getHeight_0 (JR.lexicalField this 'f_font))))))

    
(unless (fboundp 'jm_setBackgroundBasicColorP_1) (cl-defgeneric jm_setBackgroundBasicColorP_1 (this p1)))
(cl-defmethod jm_setBackgroundBasicColorP_1 ((this ABTextFieldItem) l_basicColor)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setForegroundBasicColorP_1) (cl-defgeneric jm_setForegroundBasicColorP_1 (this p1)))
(cl-defmethod jm_setForegroundBasicColorP_1 ((this ABTextFieldItem) l_basicColor)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "ABTextFieldItem" "ABTextItem")


(JR.classPackage "ABTextFieldItem" "org.allbinary.graphics.form.item")

