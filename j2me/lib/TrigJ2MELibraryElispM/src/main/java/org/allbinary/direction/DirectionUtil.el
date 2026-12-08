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
;;;; package org.allbinary.direction

(defclass DirectionUtil (JObject)
  ((f_directionArray :initform nil)
   (f_directionArray2 :initform nil)))

(defvar DirectionUtil.jcell_instance :jnone)
(defun DirectionUtil.jstatic_instance ()
  (when (eq DirectionUtil.jcell_instance :jnone) (setq DirectionUtil.jcell_instance nil) (setq DirectionUtil.jcell_instance (DirectionUtil.jnew_0)))
  DirectionUtil.jcell_instance)
(defun DirectionUtil.jset_instance (value) (setq DirectionUtil.jcell_instance value))
(gv-define-simple-setter DirectionUtil.jstatic_instance DirectionUtil.jset_instance)

    
(defun DirectionUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DirectionUtil.jstatic_instance)))))

    
(defun DirectionUtil.jnew_0 ()
  (let ((this (make-instance 'DirectionUtil)))
    (DirectionUtil.jinit_0 this)
    this))

(defun DirectionUtil.jinit_0 (this)
    (setf (slot-value this 'f_directionArray) (JR.newArray nil 10))
    (setf (slot-value this 'f_directionArray2) (JR.newArray nil 10))
  (let (l_angleFactory l_directionFactory)
    (cl-block jreturn
        (setf l_angleFactory (AngleFactory.jm_getInstance_0))
        (setf l_directionFactory (DirectionFactory.jm_getInstance_0))
        (setf (aref (JR.lexicalField this 'f_directionArray) (jm_getValue_0 (slot-value l_directionFactory 'f_LEFT))) (slot-value l_angleFactory 'f_LEFT))
        (setf (aref (JR.lexicalField this 'f_directionArray) (jm_getValue_0 (slot-value l_directionFactory 'f_RIGHT))) (slot-value l_angleFactory 'f_RIGHT))
        (setf (aref (JR.lexicalField this 'f_directionArray) (jm_getValue_0 (slot-value l_directionFactory 'f_UP))) (slot-value l_angleFactory 'f_UP))
        (setf (aref (JR.lexicalField this 'f_directionArray) (jm_getValue_0 (slot-value l_directionFactory 'f_DOWN))) (slot-value l_angleFactory 'f_DOWN))
        (setf (aref (JR.lexicalField this 'f_directionArray2) (jm_getValue_0 (slot-value l_directionFactory 'f_LEFT))) (slot-value l_angleFactory 'f_LEFT))
        (setf (aref (JR.lexicalField this 'f_directionArray2) (jm_getValue_0 (slot-value l_directionFactory 'f_RIGHT))) (slot-value l_angleFactory 'f_RIGHT))
        (setf (aref (JR.lexicalField this 'f_directionArray2) (jm_getValue_0 (slot-value l_directionFactory 'f_UP))) (slot-value l_angleFactory 'f_UP))
        (setf (aref (JR.lexicalField this 'f_directionArray2) (jm_getValue_0 (slot-value l_directionFactory 'f_DOWN))) (slot-value l_angleFactory 'f_DOWN))))
  this)

    
(unless (fboundp 'jm_getAngle_1) (cl-defgeneric jm_getAngle_1 (this p1)))
(cl-defmethod jm_getAngle_1 ((this DirectionUtil) l_direction)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_directionArray2) (jm_getValue_0 l_direction))))))

    
(unless (fboundp 'jm_getFrameAngle_1) (cl-defgeneric jm_getFrameAngle_1 (this p1)))
(cl-defmethod jm_getFrameAngle_1 ((this DirectionUtil) l_direction)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_directionArray) (jm_getValue_0 l_direction))))))


(JR.classPackage "DirectionUtil" "org.allbinary.direction")

