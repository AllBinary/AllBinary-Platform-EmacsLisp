;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package java.lang.annotation

(defclass Annotation (JObject)
  ())

(defun Annotation.jnew_0 ()
  (let ((this (make-instance 'Annotation)))
    (Annotation.jinit_0 this)
    this))

(defun Annotation.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_annotationType_0) (cl-defgeneric jm_annotationType_0 (this)))
(cl-defmethod jm_annotationType_0 ((this Annotation))
  (JR.throw (JR.newException "AbstractMethodError" "annotationType")))


(JR.classPackage "Annotation" "java.lang.annotation")

