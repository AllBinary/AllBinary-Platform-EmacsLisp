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
;;;; package org.allbinary.math

(defclass RectangleCollisionUtil (JObject)
  ())

(defvar RectangleCollisionUtil.jcell_instance :jnone)
(defun RectangleCollisionUtil.jstatic_instance ()
  (when (eq RectangleCollisionUtil.jcell_instance :jnone) (setq RectangleCollisionUtil.jcell_instance nil) (setq RectangleCollisionUtil.jcell_instance (RectangleCollisionUtil.jnew_0)))
  RectangleCollisionUtil.jcell_instance)
(defun RectangleCollisionUtil.jset_instance (value) (setq RectangleCollisionUtil.jcell_instance value))
(gv-define-simple-setter RectangleCollisionUtil.jstatic_instance RectangleCollisionUtil.jset_instance)

    
(defun RectangleCollisionUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RectangleCollisionUtil.jstatic_instance)))))

    
(defun RectangleCollisionUtil.jnew_0 ()
  (let ((this (make-instance 'RectangleCollisionUtil)))
    (RectangleCollisionUtil.jinit_0 this)
    this))

(defun RectangleCollisionUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isCollision_8) (cl-defgeneric jm_isCollision_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_isCollision_8 ((this RectangleCollisionUtil) l_rectX1 l_rectY1 l_rectX2 l_rectY2 l_rect2X1 l_rect2Y1 l_rect2X2 l_rect2Y2)
  (let ()
    (cl-block jreturn
        (if (or (or (or (>= l_rect2X1 l_rectX2) (>= l_rect2Y1 l_rectY2)) (<= l_rect2X2 l_rectX1)) (<= l_rect2Y2 l_rectY1))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_isInside_6) (cl-defgeneric jm_isInside_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_isInside_6 ((this RectangleCollisionUtil) l_rectX1 l_rectY1 l_rectX2 l_rectY2 l_x l_y)
  (let ()
    (cl-block jreturn
        (if (or (or (or (>= l_x l_rectX2) (>= l_y l_rectY2)) (<= l_x l_rectX1)) (<= l_y l_rectY1))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))


(JR.classPackage "RectangleCollisionUtil" "org.allbinary.math")

