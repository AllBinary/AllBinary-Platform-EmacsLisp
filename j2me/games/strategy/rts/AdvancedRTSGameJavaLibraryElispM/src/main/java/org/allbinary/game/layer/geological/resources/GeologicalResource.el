;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.geological.resources

(defclass GeologicalResource (JObject)
  ((f_total :initform 0)
   (f_initTotal :initform 0)))

    
(defun GeologicalResource.jnew_1 (l_initTotal)
  (let ((this (make-instance 'GeologicalResource)))
    (GeologicalResource.jinit_1 this l_initTotal)
    this))

(defun GeologicalResource.jinit_1 (this l_initTotal)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_initTotal) l_initTotal)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this GeologicalResource))
  (let ()
    (cl-block jreturn
        (jm_setTotal_1 this (JR.lexicalField this 'f_initTotal)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this GeologicalResource) l_value)
  (let (l_max)
    (cl-block jreturn
        (setf l_max (Integer.jstatic_MAX_VALUE))
        (if (> (JR.i32 (+ (jm_getTotal_0 this) l_value)) l_max)
            (progn
            (jm_setTotal_1 this l_max))
            (progn
            (jm_setTotal_1 this (JR.i32 (+ (jm_getTotal_0 this) l_value))))))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this GeologicalResource) l_value)
  (let ()
    (cl-block jreturn
        (if (< (JR.i32 (- (jm_getTotal_0 this) l_value)) 0)
            (progn
            (jm_setTotal_1 this 0))
            (progn
            (jm_setTotal_1 this (JR.i32 (- (jm_getTotal_0 this) l_value))))))))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this GeologicalResource))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_total)))))

    
(unless (fboundp 'jm_setTotal_1) (cl-defgeneric jm_setTotal_1 (this p1)))
(cl-defmethod jm_setTotal_1 ((this GeologicalResource) l_total)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_total) l_total))))


(JR.classPackage "GeologicalResource" "org.allbinary.game.layer.geological.resources")

