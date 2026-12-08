;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form.item

(defclass AllBinaryCustomCustomItem (ABCustomItem)
  ((f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)))

(JR.registerInterfaces (quote AllBinaryCustomCustomItem) (quote (UpdateMyFontInterface )))

    
(defun AllBinaryCustomCustomItem.jnew_3 (l_label l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'AllBinaryCustomCustomItem)))
    (AllBinaryCustomCustomItem.jinit_3 this l_label l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun AllBinaryCustomCustomItem.jinit_3 (this l_label l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ABCustomItem" 3 this l_label l_backgroundBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)) nil)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this AllBinaryCustomCustomItem) l_graphics)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "AllBinaryCustomCustomItem" "ABCustomItem")
(JR.inheritStatics "AllBinaryCustomCustomItem" "UpdateMyFontInterface")


(JR.classPackage "AllBinaryCustomCustomItem" "org.allbinary.graphics.form.item")

