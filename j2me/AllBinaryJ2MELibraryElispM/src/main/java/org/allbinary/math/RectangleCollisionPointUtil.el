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

(defclass RectangleCollisionPointUtil (JObject)
  ())

    
(defun RectangleCollisionPointUtil.jnew_0 ()
  (let ((this (make-instance 'RectangleCollisionPointUtil)))
    (RectangleCollisionPointUtil.jinit_0 this)
    this))

(defun RectangleCollisionPointUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun RectangleCollisionPointUtil.jm_allPointsInside_5 (l_rectX1 l_rectY1 l_rectX2 l_rectY2 l_list)
  (let (l_rectangleCollisionUtil l_point l_index)
    (cl-block jreturn
        (setf l_rectangleCollisionUtil (RectangleCollisionUtil.jm_getInstance_0))
        (setf l_point nil)
        (progn
            (setf l_index (jm_size_0 l_list))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_point (aref (slot-value l_list 'f_objectArray) l_index))
            (if (not (jm_isInside_6 l_rectangleCollisionUtil l_rectX1 l_rectY1 l_rectX2 l_rectY2 (jm_getX_0 l_point) (jm_getY_0 l_point)))
                (progn
                (cl-return-from jreturn nil)))))))
        (cl-return-from jreturn t))))

    
(defun RectangleCollisionPointUtil.jm_allPointsInsideCell_7 (l_rectX1 l_rectY1 l_rectX2 l_rectY2 l_list l_xCellSize l_yCellSize)
  (let (l_rectangleCollisionUtil l_point l_index)
    (cl-block jreturn
        (setf l_rectangleCollisionUtil (RectangleCollisionUtil.jm_getInstance_0))
        (setf l_point nil)
        (progn
            (setf l_index (jm_size_0 l_list))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_point (aref (slot-value l_list 'f_objectArray) l_index))
            (if (not (jm_isInside_6 l_rectangleCollisionUtil l_rectX1 l_rectY1 l_rectX2 l_rectY2 (JR.i32 (* (jm_getX_0 l_point) l_xCellSize)) (JR.i32 (* (jm_getY_0 l_point) l_yCellSize))))
                (progn
                (cl-return-from jreturn nil)))))))
        (cl-return-from jreturn t))))


(JR.classPackage "RectangleCollisionPointUtil" "org.allbinary.math")

