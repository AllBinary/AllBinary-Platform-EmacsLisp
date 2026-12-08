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
;;;; package org.allbinary.collision

(defclass RectangleCollisionUtil (JObject)
  ())

    
(defun RectangleCollisionUtil.jnew_0 ()
  (let ((this (make-instance 'RectangleCollisionUtil)))
    (RectangleCollisionUtil.jinit_0 this)
    this))

(defun RectangleCollisionUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun RectangleCollisionUtil.jm_isCollision_2__1 (l_rectangle l_point)
  (let ()
    (cl-block jreturn
        (if (or (or (or (> (jm_getX_0 l_point) (JR.i32 (+ (slot-value l_rectangle 'f_x) (jm_getWidth_0 l_rectangle)))) (> (jm_getY_0 l_point) (JR.i32 (+ (slot-value l_rectangle 'f_y) (jm_getHeight_0 l_rectangle))))) (< (jm_getX_0 l_point) (slot-value l_rectangle 'f_x))) (< (jm_getY_0 l_point) (slot-value l_rectangle 'f_y)))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(defun RectangleCollisionUtil.jm_isCollision_2__2 (l_rectangle1 l_rectangle2)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RectangleCollisionUtil.jm_isCollision_8 (slot-value l_rectangle1 'f_x) (slot-value l_rectangle1 'f_y) (JR.i32 (+ (slot-value l_rectangle1 'f_x) (slot-value l_rectangle1 'f_width))) (JR.i32 (+ (slot-value l_rectangle1 'f_y) (slot-value l_rectangle1 'f_height))) (slot-value l_rectangle2 'f_x) (slot-value l_rectangle2 'f_y) (JR.i32 (+ (slot-value l_rectangle2 'f_x) (slot-value l_rectangle2 'f_width))) (JR.i32 (+ (slot-value l_rectangle2 'f_y) (slot-value l_rectangle2 'f_height))))))))

(defun RectangleCollisionUtil.jm_isCollision_2 (l_rectangle1 l_rectangle2)
  (JR.overload (list
    (list (function RectangleCollisionUtil.jm_isCollision_2__1) (list "L:Rectangle" "L:GPoint"))
    (list (function RectangleCollisionUtil.jm_isCollision_2__2) (list "L:Rectangle" "L:Rectangle"))) l_rectangle1 l_rectangle2))

    
(defun RectangleCollisionUtil.jm_isCollision_8 (l_rectX1 l_rectY1 l_rectX2 l_rectY2 l_rect2X1 l_rect2Y1 l_rect2X2 l_rect2Y2)
  (let ()
    (cl-block jreturn
        (if (or (or (or (>= l_rect2X1 l_rectX2) (>= l_rect2Y1 l_rectY2)) (<= l_rect2X2 l_rectX1)) (<= l_rect2Y2 l_rectY1))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))


(JR.classPackage "RectangleCollisionUtil" "org.allbinary.collision")

