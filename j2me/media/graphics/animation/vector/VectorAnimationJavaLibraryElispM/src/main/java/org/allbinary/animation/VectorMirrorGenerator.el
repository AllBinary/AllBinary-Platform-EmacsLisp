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

(defclass VectorMirrorGenerator (JObject)
  ((f_logUtil :initform nil)
   (f_vectorAnimationUtil :initform nil)))

(defvar VectorMirrorGenerator.jcell_instance :jnone)
(defun VectorMirrorGenerator.jstatic_instance ()
  (when (eq VectorMirrorGenerator.jcell_instance :jnone) (setq VectorMirrorGenerator.jcell_instance nil) (setq VectorMirrorGenerator.jcell_instance (VectorMirrorGenerator.jnew_0)))
  VectorMirrorGenerator.jcell_instance)
(defun VectorMirrorGenerator.jset_instance (value) (setq VectorMirrorGenerator.jcell_instance value))
(gv-define-simple-setter VectorMirrorGenerator.jstatic_instance VectorMirrorGenerator.jset_instance)

    
(defun VectorMirrorGenerator.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (VectorMirrorGenerator.jstatic_instance)))))

    
(defun VectorMirrorGenerator.jnew_0 ()
  (let ((this (make-instance 'VectorMirrorGenerator)))
    (VectorMirrorGenerator.jinit_0 this)
    this))

(defun VectorMirrorGenerator.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_vectorAnimationUtil) (VectorAnimationUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_getInstance_2 ((this VectorMirrorGenerator) l_points l_width)
  (JR.overload (list
    (list (lambda ( l_points l_width) 
  (let (l_pointFactory l_pointBasicArrayList l_nextPoints l_size2 l_size l_pointsBasicArrayList l_index l_frame l_newPoints l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_pointFactory (PointFactory.jm_getInstance_0))
            (setf l_pointBasicArrayList nil)
            (setf l_nextPoints nil)
            (setf l_size2 0)
            (setf l_size (length l_points))
            (setf l_pointsBasicArrayList (BasicArrayListS.jnew_1 l_size))
            (progn
                (setf l_frame 0)
                (cl-block jbreak (while (< l_frame l_size)
                    (cl-block jcontinue
                (setf l_nextPoints (aref l_points l_frame))
                (setf l_size2 (length l_nextPoints))
                (setf l_pointBasicArrayList (BasicArrayListS.jnew_1 l_size2))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size2)
                        (cl-block jcontinue
                    (jm_add_1 l_pointBasicArrayList (jm_createXY_2 l_pointFactory (aref (aref l_nextPoints l_index) 0) (aref (aref l_nextPoints l_index) 1))))
                        (setf l_index (JR.i32 (+ l_index 1))))))
                (jm_add_1 l_pointsBasicArrayList l_pointBasicArrayList))
                    (setf l_frame (JR.i32 (+ l_frame 1))))))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_points))
                    (cl-block jcontinue
                (jm_add_1 l_pointsBasicArrayList (jm_getInstance_2 this (aref (slot-value l_pointsBasicArrayList 'f_objectArray) l_index) l_width)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_newPoints (jm_toAnimationArrayFromListOfPointList_1 (JR.lexicalField this 'f_vectorAnimationUtil) l_pointsBasicArrayList))
            (cl-return-from jreturn l_newPoints)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)
            (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY_ARRAY_ARRAY)))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "[L" "I"))
    (list (lambda ( l_pointBasicArrayList l_width) 
  (let (l_graphicsPipe)
    (cl-block jreturn
        (setf l_graphicsPipe (BasicGraphicsPipeline.jnew_1 l_pointBasicArrayList))
        (jm_createMatrix_0 l_graphicsPipe)
        (jm_mirror_1 l_graphicsPipe l_width)
        (cl-return-from jreturn (jm_getMatrix_0 l_graphicsPipe))))) (list "L:BasicArrayList" "I"))) l_points l_width))

    

(JR.classPackage "VectorMirrorGenerator" "org.allbinary.animation")

