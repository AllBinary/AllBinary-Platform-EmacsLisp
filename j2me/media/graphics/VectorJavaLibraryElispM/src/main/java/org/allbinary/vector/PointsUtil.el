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
;;;; package org.allbinary.vector

(defclass PointsUtil (JObject)
  ())

(defvar PointsUtil.jcell_instance :jnone)
(defun PointsUtil.jstatic_instance ()
  (when (eq PointsUtil.jcell_instance :jnone) (setq PointsUtil.jcell_instance nil) (setq PointsUtil.jcell_instance (PointsUtil.jnew_0)))
  PointsUtil.jcell_instance)
(defun PointsUtil.jset_instance (value) (setq PointsUtil.jcell_instance value))
(gv-define-simple-setter PointsUtil.jstatic_instance PointsUtil.jset_instance)

(defun PointsUtil.jnew_0 ()
  (let ((this (make-instance 'PointsUtil)))
    (PointsUtil.jinit_0 this)
    this))

(defun PointsUtil.jinit_0 (this)
  this)

    
(defun PointsUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PointsUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_adjustXY_3) (cl-defgeneric jm_adjustXY_3 (this p1 p2 p3)))
(cl-defmethod jm_adjustXY_3 ((this PointsUtil) l_points l_x l_y)
  (let (l_size l_newPoints l_size2 l_index2 l_index)
    (cl-block jreturn
        (setf l_size (length l_points))
        (setf l_newPoints (JR.newArray 0 l_size 0 0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_size2 (length (aref l_points l_index)))
            (setf (aref l_newPoints l_index) (JR.newArray 0 l_size2 2))
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_size2)
                    (cl-block jcontinue
                (if (not (eq (aref (aref (aref l_points l_index) l_index2) 0) 1000))
                    (progn
                    (setf (aref (aref (aref l_newPoints l_index) l_index2) 0) (JR.i32 (+ (aref (aref (aref l_points l_index) l_index2) 0) l_x)))
                    (setf (aref (aref (aref l_newPoints l_index) l_index2) 1) (JR.i32 (+ (aref (aref (aref l_points l_index) l_index2) 1) l_y))))
                    (progn
                    (setf (aref (aref (aref l_newPoints l_index) l_index2) 0) 1000)
                    (setf (aref (aref (aref l_newPoints l_index) l_index2) 1) 1000))))
                    (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_newPoints))))

    
(unless (fboundp 'jm_adjust_2) (cl-defgeneric jm_adjust_2 (this p1 p2)))
(cl-defmethod jm_adjust_2 ((this PointsUtil) l_points l_both)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_adjust_3 this l_points l_both l_both)))))

    
(unless (fboundp 'jm_adjust_3) (cl-defgeneric jm_adjust_3 (this p1 p2 p3)))
(cl-defmethod jm_adjust_3 ((this PointsUtil) l_points l_x l_y)
  (let (l_newPoints l_index2)
    (cl-block jreturn
        (setf l_newPoints (JR.newArray 0 (length l_points) 2))
        (progn
            (setf l_index2 0)
            (cl-block jbreak (while (< l_index2 (length l_points))
                (cl-block jcontinue
            (if (not (eq (aref (aref l_points l_index2) 0) 1000))
                (progn
                (setf (aref (aref l_newPoints l_index2) 0) (JR.i32 (+ (aref (aref l_points l_index2) 0) l_x)))
                (setf (aref (aref l_newPoints l_index2) 1) (JR.i32 (+ (aref (aref l_points l_index2) 1) l_y))))
                (progn
                (setf (aref (aref l_newPoints l_index2) 0) 1000)
                (setf (aref (aref l_newPoints l_index2) 1) 1000))))
                (setf l_index2 (JR.i32 (+ l_index2 1))))))
        (cl-return-from jreturn l_newPoints))))


(JR.classPackage "PointsUtil" "org.allbinary.vector")

