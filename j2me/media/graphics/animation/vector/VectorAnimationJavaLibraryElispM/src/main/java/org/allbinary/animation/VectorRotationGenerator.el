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

(defclass VectorRotationGenerator (JObject)
  ((f_logUtil :initform nil)
   (f_vectorAnimationUtil :initform nil)
   (f_angleFactory :initform nil)))

(defvar VectorRotationGenerator.jcell_instance :jnone)
(defun VectorRotationGenerator.jstatic_instance ()
  (when (eq VectorRotationGenerator.jcell_instance :jnone) (setq VectorRotationGenerator.jcell_instance nil) (setq VectorRotationGenerator.jcell_instance (VectorRotationGenerator.jnew_0)))
  VectorRotationGenerator.jcell_instance)
(defun VectorRotationGenerator.jset_instance (value) (setq VectorRotationGenerator.jcell_instance value))
(gv-define-simple-setter VectorRotationGenerator.jstatic_instance VectorRotationGenerator.jset_instance)

    
(defun VectorRotationGenerator.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (VectorRotationGenerator.jstatic_instance)))))

    
(defun VectorRotationGenerator.jnew_0 ()
  (let ((this (make-instance 'VectorRotationGenerator)))
    (VectorRotationGenerator.jinit_0 this)
    this))

(defun VectorRotationGenerator.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_vectorAnimationUtil) (VectorAnimationUtil.jm_getInstance_0))
    (setf (slot-value this 'f_angleFactory) (AngleFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this VectorRotationGenerator) l_vectorRotationInfo)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInstanceFrames_4 this (jm_getWidth_0 l_vectorRotationInfo) (jm_getHeight_0 l_vectorRotationInfo) (jm_getPoints_0 l_vectorRotationInfo) (jm_getTotalFrames_0 l_vectorRotationInfo))))))

    
(unless (fboundp 'jm_getInstanceFrames_4) (cl-defgeneric jm_getInstanceFrames_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getInstanceFrames_4 ((this VectorRotationGenerator) l_width l_height l_points l_frames)
  (let (l_totalAngle l_angleIncrement l_pointsBasicArrayList l_pointBasicArrayList l_pointFactory l_size l_index l_newPoints l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_totalAngle (slot-value (JR.lexicalField this 'f_angleFactory) 'f_TOTAL_ANGLE))
            (setf l_angleIncrement (JR.idiv (JR.i32 l_totalAngle) l_frames))
            (setf l_pointsBasicArrayList (BasicArrayListS.jnew_1 (JR.idiv (JR.i32 l_totalAngle) l_angleIncrement)))
            (setf l_pointBasicArrayList (BasicArrayListS.jnew_1 (length l_points)))
            (setf l_pointFactory (PointFactory.jm_getInstance_0))
            (setf l_size (length l_points))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_add_1 l_pointBasicArrayList (jm_createXY_2 l_pointFactory (aref (aref l_points l_index) 0) (aref (aref l_points l_index) 1))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.i32 l_totalAngle))
                    (cl-block jcontinue
                (jm_add_1 l_pointsBasicArrayList (jm_getListAtAngle_4 this l_width l_height l_pointBasicArrayList (jm_getAt_1 (JR.lexicalField this 'f_angleFactory) l_index)))
                (setf l_index (JR.i32 (+ l_index l_angleIncrement))))))
            (setf l_newPoints (jm_toAnimationArrayFromListOfPointListWithPointsPerFrame_2 (JR.lexicalField this 'f_vectorAnimationUtil) l_pointsBasicArrayList (jm_size_0 l_pointBasicArrayList)))
            (cl-return-from jreturn l_newPoints)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)
            (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY_ARRAY_ARRAY)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getListAtAngle_4) (cl-defgeneric jm_getListAtAngle_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getListAtAngle_4 ((this VectorRotationGenerator) l_width l_height l_pointBasicArrayList l_angle)
  (let (l_graphicsPipe)
    (cl-block jreturn
        (setf l_graphicsPipe (BasicGraphicsPipeline.jnew_1 l_pointBasicArrayList))
        (jm_createMatrix_0 l_graphicsPipe)
        (jm_translate_2 l_graphicsPipe (JR.i32 (- (ash l_width (- (logand 1 31))))) (JR.i32 (- (ash l_height (- (logand 1 31))))))
        (jm_rotateToAngle_1 l_graphicsPipe l_angle)
        (jm_translate_2 l_graphicsPipe (ash l_width (- (logand 1 31))) (ash l_height (- (logand 1 31))))
        (cl-return-from jreturn (jm_getMatrix_0 l_graphicsPipe)))))


(JR.classPackage "VectorRotationGenerator" "org.allbinary.animation")

