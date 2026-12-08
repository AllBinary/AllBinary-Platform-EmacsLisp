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

(defclass VectorExplosionGenerator (JObject)
  ((f_RANDOM :initform nil)
   (f_ROTATION :initform nil)
   (f_vectorAnimationUtil :initform nil)
   (f_randomRotationFactory :initform nil)))

(defvar VectorExplosionGenerator.jcell_instance :jnone)
(defun VectorExplosionGenerator.jstatic_instance ()
  (when (eq VectorExplosionGenerator.jcell_instance :jnone) (setq VectorExplosionGenerator.jcell_instance nil) (setq VectorExplosionGenerator.jcell_instance (VectorExplosionGenerator.jnew_0)))
  VectorExplosionGenerator.jcell_instance)
(defun VectorExplosionGenerator.jset_instance (value) (setq VectorExplosionGenerator.jcell_instance value))
(gv-define-simple-setter VectorExplosionGenerator.jstatic_instance VectorExplosionGenerator.jset_instance)

    
(defun VectorExplosionGenerator.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (VectorExplosionGenerator.jstatic_instance)))))

    
(defun VectorExplosionGenerator.jnew_0 ()
  (let ((this (make-instance 'VectorExplosionGenerator)))
    (VectorExplosionGenerator.jinit_0 this)
    this))

(defun VectorExplosionGenerator.jinit_0 (this)
    (setf (slot-value this 'f_RANDOM) (VectorExplosionType.jnew_0))
    (setf (slot-value this 'f_ROTATION) (VectorExplosionType.jnew_0))
    (setf (slot-value this 'f_vectorAnimationUtil) (VectorAnimationUtil.jm_getInstance_0))
    (setf (slot-value this 'f_randomRotationFactory) (RandomRotationFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_createList_3) (cl-defgeneric jm_createList_3 (this p1 p2 p3)))
(cl-defmethod jm_createList_3 ((this VectorExplosionGenerator) l_list l_howMuch l_type)
  (let (l_point l_size l_points l_index)
    (cl-block jreturn
        (setf l_point nil)
        (setf l_size (jm_size_0 l_list))
        (setf l_points (JR.newArray 0 l_size 2))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_point (aref (slot-value l_list 'f_objectArray) l_index))
            (setf (aref (aref l_points l_index) 0) (jm_getX_0 l_point))
            (setf (aref (aref l_points l_index) 1) (jm_getY_0 l_point)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_createListFromPoints_4 this l_list l_points l_howMuch l_type)))))

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this VectorExplosionGenerator) l_points l_howMuch l_type)
  (let (l_pointsBasicArrayList l_tempBasicArrayList l_newPoints)
    (cl-block jreturn
        (setf l_pointsBasicArrayList (jm_getInstanceStartFrame_4 this l_points l_howMuch l_type t))
        (setf l_tempBasicArrayList (aref (slot-value l_pointsBasicArrayList 'f_objectArray) 0))
        (setf l_newPoints (jm_toAnimationArrayFromListOfPointListWithPointsPerFrame_2 (JR.lexicalField this 'f_vectorAnimationUtil) l_pointsBasicArrayList (jm_size_0 l_tempBasicArrayList)))
        (cl-return-from jreturn l_newPoints))))

    
(unless (fboundp 'jm_getInstanceStartFrame_4) (cl-defgeneric jm_getInstanceStartFrame_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getInstanceStartFrame_4 ((this VectorExplosionGenerator) l_points l_howMuch l_type l_startFrame)
  (let (l_pointsBasicArrayList l_frameIndex l_tempBasicArrayList l_pointBasicArrayList)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_pointsBasicArrayList (BasicArrayListS.jnew_1 l_howMuch))
            (jm_add_1 l_pointsBasicArrayList (jm_createPointsBasicArrayList_1 this l_points))
            (setf l_frameIndex 0)
            (setf l_tempBasicArrayList nil)
            (setf l_pointBasicArrayList nil)
            (cl-block jbreak (while (< l_frameIndex l_howMuch)
                    (cl-block jcontinue
                (setf l_tempBasicArrayList (aref (slot-value l_pointsBasicArrayList 'f_objectArray) l_frameIndex))
                (setf l_pointBasicArrayList (jm_createListFromPoints_4 this l_tempBasicArrayList l_points l_howMuch l_type))
                (jm_add_1 l_pointsBasicArrayList l_pointBasicArrayList)
                (setf l_frameIndex (JR.i32 (+ l_frameIndex 1))))))
            (if (not l_startFrame)
                (progn
                (jm_removeAt_1 l_pointsBasicArrayList 0)))
            (cl-return-from jreturn l_pointsBasicArrayList)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createListFromPoints_4) (cl-defgeneric jm_createListFromPoints_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createListFromPoints_4 ((this VectorExplosionGenerator) l_tempBasicArrayList l_points l_howMuch l_type)
  (let (l_index l_pointBasicArrayList l_sectionBasicArrayList l_size l_index2)
    (cl-block jreturn
        (setf l_index 0)
        (setf l_pointBasicArrayList (BasicArrayListD.jnew_0))
        (setf l_sectionBasicArrayList nil)
        (cl-block jbreak (while (< l_index (length l_points))
                (cl-block jcontinue
            (setf l_sectionBasicArrayList (BasicArrayListD.jnew_0))
            (cl-block jbreak (while (not (eq (aref (aref l_points l_index) 0) 1000))
                    (cl-block jcontinue
                (jm_add_1 l_sectionBasicArrayList (aref (slot-value l_tempBasicArrayList 'f_objectArray) l_index))
                (setf l_index (JR.i32 (+ l_index 1)))
                (if (>= l_index (length l_points))
                    (progn
                    (cl-return-from jbreak))))))
            (setf l_sectionBasicArrayList (RandomTranslation.jm_getInstance_2 l_sectionBasicArrayList l_howMuch))
            (if (eq l_type (JR.lexicalField this 'f_ROTATION))
                (progn
                (setf l_sectionBasicArrayList (jm_getInstanceList_2 (JR.lexicalField this 'f_randomRotationFactory) l_sectionBasicArrayList l_howMuch))))
            (setf l_size (jm_size_0 l_sectionBasicArrayList))
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_size)
                    (cl-block jcontinue
                (jm_add_1 l_pointBasicArrayList (aref (slot-value l_sectionBasicArrayList 'f_objectArray) l_index2)))
                    (setf l_index2 (JR.i32 (+ l_index2 1))))))
            (if (>= l_index (length l_points))
                (progn
                (cl-return-from jbreak))
                (if (eq (aref (aref l_points l_index) 0) 1000)
                (progn
                (jm_add_1 l_pointBasicArrayList (aref (slot-value l_tempBasicArrayList 'f_objectArray) l_index))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
        (cl-return-from jreturn l_pointBasicArrayList))))

    
(unless (fboundp 'jm_createPointsBasicArrayList_1) (cl-defgeneric jm_createPointsBasicArrayList_1 (this p1)))
(cl-defmethod jm_createPointsBasicArrayList_1 ((this VectorExplosionGenerator) l_points)
  (let (l_firstPointBasicArrayList l_pointFactory l_index)
    (cl-block jreturn
        (if (= (length l_points) 0)
            (progn
            (JR.throw (JR.newException "Exception" "Not Points Provided"))))
        (setf l_firstPointBasicArrayList (BasicArrayListS.jnew_1 (length l_points)))
        (setf l_pointFactory (PointFactory.jm_getInstance_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_points))
                (cl-block jcontinue
            (jm_add_1 l_firstPointBasicArrayList (jm_createXY_2 l_pointFactory (aref (aref l_points l_index) 0) (aref (aref l_points l_index) 1))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_firstPointBasicArrayList))))


(JR.classPackage "VectorExplosionGenerator" "org.allbinary.animation")

