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

(defclass BasicGraphicsPipeline (JObject)
  ((f_pointBasicArrayList :initform nil)
   (f_noDecimalTrigTable :initform nil)))

    
(defun BasicGraphicsPipeline.jnew_1 (l_points)
  (let ((this (make-instance 'BasicGraphicsPipeline)))
    (BasicGraphicsPipeline.jinit_1 this l_points)
    this))

(defun BasicGraphicsPipeline.jinit_1 (this l_points)
    
    (setf (slot-value this 'f_noDecimalTrigTable) (NoDecimalTrigTable.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pointBasicArrayList) l_points)))
  this)

    
(unless (fboundp 'jm_setInitMatrix_1) (cl-defgeneric jm_setInitMatrix_1 (this p1)))
(cl-defmethod jm_setInitMatrix_1 ((this BasicGraphicsPipeline) l_points)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pointBasicArrayList) l_points))))

    
(unless (fboundp 'jm_createMatrix_0) (cl-defgeneric jm_createMatrix_0 (this)))
(cl-defmethod jm_createMatrix_0 ((this BasicGraphicsPipeline))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_translate_2) (cl-defgeneric jm_translate_2 (this p1 p2)))
(cl-defmethod jm_translate_2 ((this BasicGraphicsPipeline) l_x l_y)
  (let (l_newBasicArrayList l_size l_pointFactory l_secondPoint l_index)
    (cl-block jreturn
        (setf l_newBasicArrayList (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_pointBasicArrayList)))
        (setf l_pointFactory (PointFactory.jm_getInstance_0))
        (setf l_secondPoint nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_secondPoint (aref (slot-value (JR.lexicalField this 'f_pointBasicArrayList) 'f_objectArray) l_index))
            (if (/= (jm_getX_0 l_secondPoint) 1000)
                (progn
                (jm_add_1 l_newBasicArrayList (jm_createXY_2 l_pointFactory (JR.i32 (+ (jm_getX_0 l_secondPoint) l_x)) (JR.i32 (+ (jm_getY_0 l_secondPoint) l_y)))))
                (progn
                (jm_add_1 l_newBasicArrayList l_secondPoint))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_pointBasicArrayList) l_newBasicArrayList))))

    
(unless (fboundp 'jm_rotateToAngle_1) (cl-defgeneric jm_rotateToAngle_1 (this p1)))
(cl-defmethod jm_rotateToAngle_1 ((this BasicGraphicsPipeline) l_angle)
  (let ()
    (cl-block jreturn
        (jm_rotate_1 this (JR.i32 (jm_getValue_0 l_angle))))))

    
(unless (fboundp 'jm_rotate_1) (cl-defgeneric jm_rotate_1 (this p1)))
(cl-defmethod jm_rotate_1 ((this BasicGraphicsPipeline) l_angle)
  (let (l_newBasicArrayList l_secondPoint l_y l_secondX l_secondY l_point l_pointFactory l_size l_sin l_cos l_index)
    (cl-block jreturn
        (setf l_newBasicArrayList (BasicArrayListD.jnew_0))
        (setf l_secondPoint nil)
        (setf l_y 0)
        (setf l_secondX 0)
        (setf l_secondY 0)
        (setf l_point nil)
        (setf l_pointFactory (PointFactory.jm_getInstance_0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_pointBasicArrayList)))
        (setf l_sin 0)
        (setf l_cos 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_secondPoint (aref (slot-value (JR.lexicalField this 'f_pointBasicArrayList) 'f_objectArray) l_index))
            (if (/= (jm_getX_0 l_secondPoint) 1000)
                (progn
                (setf l_sin (jm_sin_1 (JR.lexicalField this 'f_noDecimalTrigTable) l_angle))
                (setf l_cos (jm_cos_1 (JR.lexicalField this 'f_noDecimalTrigTable) l_angle))
                (setf l_y (JR.i64 (* (JR.i64 (jm_getY_0 l_secondPoint)) l_sin)))
                (setf l_secondX (JR.i64 (- (JR.i64 (* (JR.i64 (jm_getX_0 l_secondPoint)) l_cos)) l_y)))
                (setf l_secondY (JR.i64 (+ (JR.i64 (* (JR.i64 (jm_getX_0 l_secondPoint)) l_sin)) (JR.i64 (* (JR.i64 (jm_getY_0 l_secondPoint)) l_cos)))))
                (setf l_point (jm_createXY_2 l_pointFactory (JR.idiv (JR.i32 l_secondX) 10000) (JR.idiv (JR.i32 l_secondY) 10000)))
                (jm_add_1 l_newBasicArrayList l_point))
                (progn
                (jm_add_1 l_newBasicArrayList l_secondPoint))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_pointBasicArrayList) l_newBasicArrayList))))

    
(unless (fboundp 'jm_mirror_1) (cl-defgeneric jm_mirror_1 (this p1)))
(cl-defmethod jm_mirror_1 ((this BasicGraphicsPipeline) l_width)
  (let (l_pointFactory l_halfWidth l_newBasicArrayList l_secondPoint l_newX l_point l_size l_index)
    (cl-block jreturn
        (setf l_pointFactory (PointFactory.jm_getInstance_0))
        (setf l_halfWidth (ash l_width (- (logand 1 31))))
        (setf l_newBasicArrayList (BasicArrayListD.jnew_0))
        (setf l_secondPoint nil)
        (setf l_newX 0)
        (setf l_point nil)
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_pointBasicArrayList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_secondPoint (aref (slot-value (JR.lexicalField this 'f_pointBasicArrayList) 'f_objectArray) l_index))
            (if (/= (jm_getX_0 l_secondPoint) 1000)
                (progn
                (setf l_newX 0)
                (if (> (jm_getX_0 l_secondPoint) l_halfWidth)
                    (progn
                    (setf l_newX (JR.i32 (- l_halfWidth (JR.i32 (- (jm_getX_0 l_secondPoint) l_halfWidth))))))
                    (progn
                    (setf l_newX (JR.i32 (+ l_halfWidth (JR.i32 (- l_halfWidth (jm_getX_0 l_secondPoint))))))))
                (setf l_point (jm_createXY_2 l_pointFactory l_newX (jm_getY_0 l_secondPoint)))
                (jm_add_1 l_newBasicArrayList l_point))
                (progn
                (jm_add_1 l_newBasicArrayList l_secondPoint))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_pointBasicArrayList) l_newBasicArrayList))))

    
(unless (fboundp 'jm_getMatrix_0) (cl-defgeneric jm_getMatrix_0 (this)))
(cl-defmethod jm_getMatrix_0 ((this BasicGraphicsPipeline))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pointBasicArrayList)))))


(JR.classPackage "BasicGraphicsPipeline" "org.allbinary.graphics.pipeline")

