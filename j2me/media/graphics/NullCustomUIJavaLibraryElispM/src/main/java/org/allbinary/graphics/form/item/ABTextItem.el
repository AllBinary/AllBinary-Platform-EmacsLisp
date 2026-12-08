;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form.item

(defclass ABTextItem (AllBinaryCustomCustomItem)
  ())

(JR.registerInterfaces (quote ABTextItem) (quote (ABCustomItemInterface )))

    
(defun ABTextItem.jnew_5 (l_label l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'ABTextItem)))
    (ABTextItem.jinit_5 this l_label l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun ABTextItem.jinit_5 (this l_label l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryCustomCustomItem" 3 this l_label l_backgroundBasicColor l_foregroundBasicColor) nil)))
  this)

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this ABTextItem) l_keyCode)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintUnselected_3) (cl-defgeneric jm_paintUnselected_3 (this p1 p2 p3)))
(cl-defmethod jm_paintUnselected_3 ((this ABTextItem) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getLabelStringComponent_0) (cl-defgeneric jm_getLabelStringComponent_0 (this)))
(cl-defmethod jm_getLabelStringComponent_0 ((this ABTextItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ABStringComponent.jstatic_NULL_STRING_COMPONENT)))))

    
(unless (fboundp 'jm_getMinimumWidth_0) (cl-defgeneric jm_getMinimumWidth_0 (this)))
(cl-defmethod jm_getMinimumWidth_0 ((this ABTextItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AllBinaryCustomCustomItem) (function jm_getMinimumWidth_0) this)))))

    
(unless (fboundp 'jm_getMinimumHeight_0) (cl-defgeneric jm_getMinimumHeight_0 (this)))
(cl-defmethod jm_getMinimumHeight_0 ((this ABTextItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AllBinaryCustomCustomItem) (function jm_getMinimumHeight_0) this)))))

    
(unless (fboundp 'jm_getLabel_0) (cl-defgeneric jm_getLabel_0 (this)))
(cl-defmethod jm_getLabel_0 ((this ABTextItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AllBinaryCustomCustomItem) (function jm_getLabel_0) this)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this ABTextItem) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AllBinaryCustomCustomItem) (function jm_paintXY_3) this l_graphics l_x l_y))))
(JR.inheritStatics "ABTextItem" "AllBinaryCustomCustomItem")
(JR.inheritStatics "ABTextItem" "ABCustomItemInterface")


(JR.classPackage "ABTextItem" "org.allbinary.graphics.form.item")

