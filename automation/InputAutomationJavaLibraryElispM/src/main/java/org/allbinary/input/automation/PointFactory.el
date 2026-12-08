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
;;;; package org.allbinary.input.automation

(defclass PointFactory (JObject)
  ())

(defvar PointFactory.jcell_pointArray :jnone)
(defun PointFactory.jstatic_pointArray ()
  (when (eq PointFactory.jcell_pointArray :jnone) (setq PointFactory.jcell_pointArray nil) (setq PointFactory.jcell_pointArray (JR.newArray nil 3000 3000)))
  PointFactory.jcell_pointArray)
(defun PointFactory.jset_pointArray (value) (setq PointFactory.jcell_pointArray value))
(gv-define-simple-setter PointFactory.jstatic_pointArray PointFactory.jset_pointArray)

    
(defun PointFactory.jnew_0 ()
  (let ((this (make-instance 'PointFactory)))
    (PointFactory.jinit_0 this)
    this))

(defun PointFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun PointFactory.jm_getInstance_2 (l_x l_y)
  (let (l_point)
    (cl-block jreturn
        (setf l_point (aref (aref (PointFactory.jstatic_pointArray) l_x) l_y))
        (if (null l_point)
            (progn
            (setf (aref (aref (PointFactory.jstatic_pointArray) l_x) l_y) (Point.jnew_2 l_x l_y))
            (setf l_point (aref (aref (PointFactory.jstatic_pointArray) l_x) l_y))))
        (cl-return-from jreturn l_point))))


(JR.classPackage "PointFactory" "org.allbinary.input.automation")

