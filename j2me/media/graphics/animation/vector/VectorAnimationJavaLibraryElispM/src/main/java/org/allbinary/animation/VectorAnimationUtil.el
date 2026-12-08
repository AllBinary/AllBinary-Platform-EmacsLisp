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
;;;; package org.allbinary.animation

(defclass VectorAnimationUtil (JObject)
  ())

(defvar VectorAnimationUtil.jcell_instance :jnone)
(defun VectorAnimationUtil.jstatic_instance ()
  (when (eq VectorAnimationUtil.jcell_instance :jnone) (setq VectorAnimationUtil.jcell_instance nil) (setq VectorAnimationUtil.jcell_instance (VectorAnimationUtil.jnew_0)))
  VectorAnimationUtil.jcell_instance)
(defun VectorAnimationUtil.jset_instance (value) (setq VectorAnimationUtil.jcell_instance value))
(gv-define-simple-setter VectorAnimationUtil.jstatic_instance VectorAnimationUtil.jset_instance)

    
(defun VectorAnimationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (VectorAnimationUtil.jstatic_instance)))))

    
(defun VectorAnimationUtil.jnew_0 ()
  (let ((this (make-instance 'VectorAnimationUtil)))
    (VectorAnimationUtil.jinit_0 this)
    this))

(defun VectorAnimationUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_toAnimationArrayFromListOfPointListWithPointsPerFrame_2) (cl-defgeneric jm_toAnimationArrayFromListOfPointListWithPointsPerFrame_2 (this p1 p2)))
(cl-defmethod jm_toAnimationArrayFromListOfPointListWithPointsPerFrame_2 ((this VectorAnimationUtil) l_vector l_pointsPerFrame)
  (let (l_size l_points l_nextBasicArrayList l_framePoints l_pointIndex l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_vector))
        (setf l_points (JR.newArray 0 l_size l_pointsPerFrame 2))
        (setf l_nextBasicArrayList nil)
        (setf l_framePoints nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextBasicArrayList (aref (slot-value l_vector 'f_objectArray) l_index))
            (setf l_framePoints (jm_toFrameArrayFromPointBasicArrayList_1 this l_nextBasicArrayList))
            (progn
                (setf l_pointIndex 0)
                (cl-block jbreak (while (< l_pointIndex (length l_framePoints))
                    (cl-block jcontinue
                (setf (aref (aref (aref l_points l_index) l_pointIndex) 0) (aref (aref l_framePoints l_pointIndex) 0))
                (setf (aref (aref (aref l_points l_index) l_pointIndex) 1) (aref (aref l_framePoints l_pointIndex) 1)))
                    (setf l_pointIndex (JR.i32 (+ l_pointIndex 1)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_points))))

    
(unless (fboundp 'jm_toAnimationArrayFromListOfPointList_1) (cl-defgeneric jm_toAnimationArrayFromListOfPointList_1 (this p1)))
(cl-defmethod jm_toAnimationArrayFromListOfPointList_1 ((this VectorAnimationUtil) l_vector)
  (let (l_size l_points l_nextBasicArrayList l_framePoints l_pointIndex l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_vector))
        (setf l_points (JR.newArray 0 l_size 0 0))
        (setf l_nextBasicArrayList nil)
        (setf l_framePoints nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextBasicArrayList (aref (slot-value l_vector 'f_objectArray) l_index))
            (setf l_framePoints (jm_toFrameArrayFromPointBasicArrayList_1 this l_nextBasicArrayList))
            (setf (aref l_points l_index) (JR.newArray 0 (length l_framePoints) 2))
            (progn
                (setf l_pointIndex 0)
                (cl-block jbreak (while (< l_pointIndex (length l_framePoints))
                    (cl-block jcontinue
                (setf (aref (aref (aref l_points l_index) l_pointIndex) 0) (aref (aref l_framePoints l_pointIndex) 0))
                (setf (aref (aref (aref l_points l_index) l_pointIndex) 1) (aref (aref l_framePoints l_pointIndex) 1)))
                    (setf l_pointIndex (JR.i32 (+ l_pointIndex 1)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_points))))

    
(unless (fboundp 'jm_toFrameArrayFromPointBasicArrayList_1) (cl-defgeneric jm_toFrameArrayFromPointBasicArrayList_1 (this p1)))
(cl-defmethod jm_toFrameArrayFromPointBasicArrayList_1 ((this VectorAnimationUtil) l_list)
  (let (l_points l_size l_nextPoint l_index)
    (cl-block jreturn
        (setf l_points (JR.newArray 0 (jm_size_0 l_list) 2))
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextPoint (aref (slot-value l_list 'f_objectArray) l_index))
            (setf (aref (aref l_points l_index) 0) (jm_getX_0 l_nextPoint))
            (setf (aref (aref l_points l_index) 1) (jm_getY_0 l_nextPoint)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_points))))


(JR.classPackage "VectorAnimationUtil" "org.allbinary.animation")

