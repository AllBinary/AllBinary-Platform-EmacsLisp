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
;;;; package org.allbinary.animation.vector

(defclass VectorCenterGenerator (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_minX :initform 0)
   (f_minY :initform 0)
   (f_maxX :initform 0)
   (f_maxY :initform 0)
   (f_dx :initform 0)
   (f_dy :initform 0)
   (f_width :initform 0)
   (f_height :initform 0)))

    
(defun VectorCenterGenerator.jnew_0 ()
  (let ((this (make-instance 'VectorCenterGenerator)))
    (VectorCenterGenerator.jinit_0 this)
    this))

(defun VectorCenterGenerator.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_minX) (Integer.jstatic_MAX_VALUE))
    (setf (slot-value this 'f_minY) (Integer.jstatic_MAX_VALUE))
    (setf (slot-value this 'f_maxX) (Integer.jstatic_MIN_VALUE))
    (setf (slot-value this 'f_maxY) (Integer.jstatic_MIN_VALUE))
    (setf (slot-value this 'f_dx) 0)
    (setf (slot-value this 'f_dy) 0)
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_calculate_1) (cl-defgeneric jm_calculate_1 (this p1)))
(cl-defmethod jm_calculate_1 ((this VectorCenterGenerator) l_hashMap)
  (let (l_graphicItemArray l_size l_item l_index l_max l_middle l_commonLabels l_s l_currentMiddleX l_currentMiddleY)
    (cl-block jreturn
        (setf l_graphicItemArray (jm_toArray_0 (jm_keySet_0 l_hashMap)))
        (setf l_size (length l_graphicItemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (jm_get_1 l_hashMap (aref l_graphicItemArray l_index)))
            (if (eq (jm_getName_0 l_item) (LinesGraphicItem.jm_getStaticName_0))
                (progn
                (jm_getInstance_1 this (jm_getPoints_0 (jm_getPointsInterface_0 l_item))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "minX: " (JR.str (JR.lexicalField this 'f_minX))) " minY: ") (JR.str (JR.lexicalField this 'f_minY))) " maxX: ") (JR.str (JR.lexicalField this 'f_maxX))) " maxY: ") (JR.str (JR.lexicalField this 'f_maxY))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))
        (jm_setWidth_1 this (JR.i32 (- (JR.lexicalField this 'f_maxX) (JR.lexicalField this 'f_minX))))
        (jm_setHeight_1 this (JR.i32 (- (JR.lexicalField this 'f_maxY) (JR.lexicalField this 'f_minY))))
        (setf l_max (jm_getWidth_0 this))
        (if (> (jm_getHeight_0 this) l_max)
            (progn
            (setf l_max (jm_getHeight_0 this))))
        (setf l_middle (JR.idiv l_max 2))
        (setf l_commonLabels (CommonLabels.jm_getInstance_0))
        (setf l_s (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value l_commonLabels 'f_WIDTH_LABEL)) (jm_getWidth_0 this)) (slot-value l_commonLabels 'f_HEIGHT_LABEL)) (jm_getHeight_0 this)) " max: ") l_max) " middle: ") l_middle)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_s this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))
        (setf l_currentMiddleX (JR.i32 (+ (JR.lexicalField this 'f_minX) (JR.idiv (jm_getWidth_0 this) 2))))
        (setf l_currentMiddleY (JR.i32 (+ (JR.lexicalField this 'f_minY) (JR.idiv (jm_getHeight_0 this) 2))))
        (setf (JR.lexicalField this 'f_dx) (JR.i32 (- l_middle l_currentMiddleX)))
        (setf (JR.lexicalField this 'f_dy) (JR.i32 (- l_middle l_currentMiddleY))))))

    
(unless (fboundp 'jm_transform_1) (cl-defgeneric jm_transform_1 (this p1)))
(cl-defmethod jm_transform_1 ((this VectorCenterGenerator) l_hashMap)
  (let (l_graphicItemArray l_size l_item l_list l_newPoints l_index)
    (cl-block jreturn
        (jm_calculate_1 this l_hashMap)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) " dx: ") (JR.lexicalField this 'f_dx)) " dy: ") (JR.lexicalField this 'f_dy))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))
        (setf l_graphicItemArray (jm_toArray_0 (jm_keySet_0 l_hashMap)))
        (setf l_size (length l_graphicItemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (jm_get_1 l_hashMap (aref l_graphicItemArray l_index)))
            (setf l_list (VectorCenterGenerator.jm_translate_3 (jm_getPoints_0 (jm_getPointsInterface_0 l_item)) (JR.lexicalField this 'f_dx) (JR.lexicalField this 'f_dy)))
            (setf l_newPoints (Points.jnew_0))
            (jm_addPoints_1 l_newPoints l_list)
            (jm_setPointsInterface_1 l_item l_newPoints))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this VectorCenterGenerator) l_pointVector)
  (let (l_size l_point l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_size (jm_size_0 l_pointVector))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_point (jm_get_1 l_pointVector l_index))
                (if (< (jm_getX_0 l_point) (JR.lexicalField this 'f_minX))
                    (progn
                    (setf (JR.lexicalField this 'f_minX) (jm_getX_0 l_point))))
                (if (> (jm_getX_0 l_point) (JR.lexicalField this 'f_maxX))
                    (progn
                    (setf (JR.lexicalField this 'f_maxX) (jm_getX_0 l_point))))
                (if (< (jm_getY_0 l_point) (JR.lexicalField this 'f_minY))
                    (progn
                    (setf (JR.lexicalField this 'f_minY) (jm_getY_0 l_point))))
                (if (> (jm_getY_0 l_point) (JR.lexicalField this 'f_maxY))
                    (progn
                    (setf (JR.lexicalField this 'f_maxY) (jm_getY_0 l_point)))))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE) l_e)
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun VectorCenterGenerator.jm_translate_3 (l_list l_x l_y)
  (let (l_graphicsPipe)
    (cl-block jreturn
        (setf l_graphicsPipe (BasicGraphicsPipeline.jnew_1 l_list))
        (jm_createMatrix_0 l_graphicsPipe)
        (jm_translate_2 l_graphicsPipe l_x l_y)
        (cl-return-from jreturn (jm_getMatrix_0 l_graphicsPipe)))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this VectorCenterGenerator))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_width)))))

    
(unless (fboundp 'jm_setWidth_1) (cl-defgeneric jm_setWidth_1 (this p1)))
(cl-defmethod jm_setWidth_1 ((this VectorCenterGenerator) l_width)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_width) l_width))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this VectorCenterGenerator))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_height)))))

    
(unless (fboundp 'jm_setHeight_1) (cl-defgeneric jm_setHeight_1 (this p1)))
(cl-defmethod jm_setHeight_1 ((this VectorCenterGenerator) l_height)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_height) l_height))))


(JR.classPackage "VectorCenterGenerator" "org.allbinary.animation.vector")

