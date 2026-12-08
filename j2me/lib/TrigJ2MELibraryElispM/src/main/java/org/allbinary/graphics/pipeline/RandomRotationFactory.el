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
;;;; package org.allbinary.graphics.pipeline

(defclass RandomRotationFactory (JObject)
  ((f_myRandomFactory :initform nil)
   (f_angleFactory :initform nil)))

(defvar RandomRotationFactory.jcell_instance :jnone)
(defun RandomRotationFactory.jstatic_instance ()
  (when (eq RandomRotationFactory.jcell_instance :jnone) (setq RandomRotationFactory.jcell_instance nil) (setq RandomRotationFactory.jcell_instance (RandomRotationFactory.jnew_0)))
  RandomRotationFactory.jcell_instance)
(defun RandomRotationFactory.jset_instance (value) (setq RandomRotationFactory.jcell_instance value))
(gv-define-simple-setter RandomRotationFactory.jstatic_instance RandomRotationFactory.jset_instance)

(defun RandomRotationFactory.jnew_0 ()
  (let ((this (make-instance 'RandomRotationFactory)))
    (RandomRotationFactory.jinit_0 this)
    this))

(defun RandomRotationFactory.jinit_0 (this)
    (setf (slot-value this 'f_myRandomFactory) (MyRandomFactory.jm_getInstance_0))
    (setf (slot-value this 'f_angleFactory) (AngleFactory.jm_getInstance_0))
  this)

    
(defun RandomRotationFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RandomRotationFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstanceList_2) (cl-defgeneric jm_getInstanceList_2 (this p1 p2)))
(cl-defmethod jm_getInstanceList_2 ((this RandomRotationFactory) l_vector l_howMuch)
  (let (l_graphicsPipe)
    (cl-block jreturn
        (setf l_graphicsPipe (BasicGraphicsPipeline.jnew_1 l_vector))
        (jm_createMatrix_0 l_graphicsPipe)
        (jm_rotateToAngle_1 l_graphicsPipe (jm_getAt_1 (JR.lexicalField this 'f_angleFactory) (jm_getNextRandomAngle_1 this l_howMuch)))
        (cl-return-from jreturn (jm_getMatrix_0 l_graphicsPipe)))))

    
(unless (fboundp 'jm_getNextRandomAngle_1) (cl-defgeneric jm_getNextRandomAngle_1 (this p1)))
(cl-defmethod jm_getNextRandomAngle_1 ((this RandomRotationFactory) l_howMuch)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getNextInt_1 (JR.lexicalField this 'f_myRandomFactory) (JR.i32 (* l_howMuch 10)))))))


(JR.classPackage "RandomRotationFactory" "org.allbinary.graphics.pipeline")

