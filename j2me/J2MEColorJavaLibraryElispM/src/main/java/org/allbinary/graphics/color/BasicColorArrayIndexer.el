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
;;;; package org.allbinary.graphics.color

(defclass BasicColorArrayIndexer (JObject)
  ((f_basicColorArray :initform nil)
   (f_circularIndexUtil :initform nil)))

    
(defun BasicColorArrayIndexer.jnew_1 (l_basicColorArray)
  (let ((this (make-instance 'BasicColorArrayIndexer)))
    (BasicColorArrayIndexer.jinit_1 this l_basicColorArray)
    this))

(defun BasicColorArrayIndexer.jinit_1 (this l_basicColorArray)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicColorArray) l_basicColorArray)
        (setf (JR.lexicalField this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 (length (JR.lexicalField this 'f_basicColorArray))))))
  this)

    
(unless (fboundp 'jm_next_0) (cl-defgeneric jm_next_0 (this)))
(cl-defmethod jm_next_0 ((this BasicColorArrayIndexer))
  (let ()
    (cl-block jreturn
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil)))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this BasicColorArrayIndexer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_basicColorArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))))))

    
(unless (fboundp 'jm_getBasicColorArray_0) (cl-defgeneric jm_getBasicColorArray_0 (this)))
(cl-defmethod jm_getBasicColorArray_0 ((this BasicColorArrayIndexer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicColorArray)))))


(JR.classPackage "BasicColorArrayIndexer" "org.allbinary.graphics.color")

