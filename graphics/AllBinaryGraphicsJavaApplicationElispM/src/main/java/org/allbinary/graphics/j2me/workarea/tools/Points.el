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
;;;; package org.allbinary.graphics.j2me.workarea.tools

(defclass Points (JObject)
  ((f_pointVector :initform nil)))

(JR.registerInterfaces (quote Points) (quote (PointsInterface )))

    
(defun Points.jnew_0 ()
  (let ((this (make-instance 'Points)))
    (Points.jinit_0 this)
    this))

(defun Points.jinit_0 (this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pointVector) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this Points))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_pointVector)))))

    
(unless (fboundp 'jm_getPoints_0) (cl-defgeneric jm_getPoints_0 (this)))
(cl-defmethod jm_getPoints_0 ((this Points))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pointVector)))))

    
(unless (fboundp 'jm_addPoints_1) (cl-defgeneric jm_addPoints_1 (this p1)))
(cl-defmethod jm_addPoints_1 ((this Points) l_vector)
  (let ()
    (cl-block jreturn
        (jm_addAll2_1 (JR.lexicalField this 'f_pointVector) l_vector))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this Points))
  (let ()
    (cl-block jreturn
        (if (> (jm_size_0 (JR.lexicalField this 'f_pointVector)) 1)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this Points))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_pointVector))))))
(JR.inheritStatics "Points" "PointsInterface")


(JR.classPackage "Points" "org.allbinary.graphics.j2me.workarea.tools")

