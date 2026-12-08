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
;;;; package org.allbinary.game.ag.layer.pickup.points

(defclass PointsLayer (AllBinaryLayer)
  ((f_points :initform 0)))

    
(defun PointsLayer.jnew_1 (l_points)
  (let ((this (make-instance 'PointsLayer)))
    (PointsLayer.jinit_1 this l_points)
    this))

(defun PointsLayer.jinit_1 (this l_points)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryLayer" 3 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) 0 0) (ViewPosition.jm_getInstanceD_0))
     nil)
        (setf (JR.lexicalField this 'f_points) l_points)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this PointsLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this PointsLayer) l_scoreableInterface)
  (let ()
    (cl-block jreturn
        (jm_addPoints_1 l_scoreableInterface (JR.lexicalField this 'f_points)))))
(JR.inheritStatics "PointsLayer" "AllBinaryLayer")


(JR.classPackage "PointsLayer" "org.allbinary.game.ag.layer.pickup.points")

