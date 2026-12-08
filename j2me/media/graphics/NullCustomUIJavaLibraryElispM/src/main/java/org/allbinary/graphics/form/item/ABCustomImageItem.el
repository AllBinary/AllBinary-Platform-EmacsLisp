;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form.item

(defclass ABCustomImageItem (ABCustomItem)
  ((f_yOffset :initform 0)))

    
(defun ABCustomImageItem.jnew_6 (l_label l_image l_layout l_altText l_basicColor l_yOffset)
  (let ((this (make-instance 'ABCustomImageItem)))
    (ABCustomImageItem.jinit_6 this l_label l_image l_layout l_altText l_basicColor l_yOffset)
    this))

(defun ABCustomImageItem.jinit_6 (this l_label l_image l_layout l_altText l_basicColor l_yOffset)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ABCustomItem" 3 this l_label l_basicColor l_basicColor)
    (setf (slot-value this 'f_yOffset) 0) nil)))
  this)

    
(unless (fboundp 'jm_getImage_0) (cl-defgeneric jm_getImage_0 (this)))
(cl-defmethod jm_getImage_0 ((this ABCustomImageItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullImage.jstatic_NULL_IMAGE)))))
(JR.inheritStatics "ABCustomImageItem" "ABCustomItem")


(JR.classPackage "ABCustomImageItem" "org.allbinary.graphics.form.item")

