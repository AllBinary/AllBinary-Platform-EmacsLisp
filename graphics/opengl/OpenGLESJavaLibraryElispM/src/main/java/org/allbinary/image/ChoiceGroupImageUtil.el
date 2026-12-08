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
;;;; package org.allbinary.image

(defclass ChoiceGroupImageUtil (JObject)
  ())

(defvar ChoiceGroupImageUtil.jcell_instance :jnone)
(defun ChoiceGroupImageUtil.jstatic_instance ()
  (when (eq ChoiceGroupImageUtil.jcell_instance :jnone) (setq ChoiceGroupImageUtil.jcell_instance nil) (setq ChoiceGroupImageUtil.jcell_instance (ChoiceGroupImageUtil.jnew_0)))
  ChoiceGroupImageUtil.jcell_instance)
(defun ChoiceGroupImageUtil.jset_instance (value) (setq ChoiceGroupImageUtil.jcell_instance value))
(gv-define-simple-setter ChoiceGroupImageUtil.jstatic_instance ChoiceGroupImageUtil.jset_instance)

(defun ChoiceGroupImageUtil.jnew_0 ()
  (let ((this (make-instance 'ChoiceGroupImageUtil)))
    (ChoiceGroupImageUtil.jinit_0 this)
    this))

(defun ChoiceGroupImageUtil.jinit_0 (this)
  this)

    
(defun ChoiceGroupImageUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ChoiceGroupImageUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this ChoiceGroupImageUtil))
  (let (l_features l_choiceGroupFactory l_imageArray l_preResourceImageUtil l_size l_index)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (setf l_choiceGroupFactory (ChoiceGroupImageFactory.jm_getInstance_0))
        (setf l_imageArray (jm_getImageArray_0 l_choiceGroupFactory))
        (if (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
            (progn
            (setf l_preResourceImageUtil (PreResourceImageUtil.jm_getInstance_0))
            (setf l_size (length l_imageArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf (aref l_imageArray l_index) (jm_encapsulate_1 l_preResourceImageUtil (aref l_imageArray l_index))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_init_1 l_choiceGroupFactory l_imageArray))))))

    
(JR.defmethod jm_update_1 ((this ChoiceGroupImageUtil) l_gl)
  (JR.overload (list
    (list (lambda ( l_gl) 
  (let (l_features l_choiceGroupFactory l_imageArray l_preResourceImageUtil l_size l_index)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (setf l_choiceGroupFactory (ChoiceGroupImageFactory.jm_getInstance_0))
        (setf l_imageArray (jm_getImageArray_0 l_choiceGroupFactory))
        (if (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
            (progn
            (setf l_preResourceImageUtil (PreResourceImageUtil.jm_getInstance_0))
            (setf l_size (length l_imageArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_updateGL_2 l_preResourceImageUtil l_gl (aref l_imageArray l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (jm_init_1 l_choiceGroupFactory l_imageArray)))) (list "L:GL"))
    (list (lambda ( l_graphics) 
  (let (l_features l_choiceGroupFactory l_imageArray l_preResourceImageUtil l_size l_index)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (setf l_choiceGroupFactory (ChoiceGroupImageFactory.jm_getInstance_0))
        (setf l_imageArray (jm_getImageArray_0 l_choiceGroupFactory))
        (if (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
            (progn
            (setf l_preResourceImageUtil (PreResourceImageUtil.jm_getInstance_0))
            (setf l_size (length l_imageArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_update_2 l_preResourceImageUtil l_graphics (aref l_imageArray l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (jm_init_1 l_choiceGroupFactory l_imageArray)))) (list "L:Graphics"))) l_gl))

    

(JR.classPackage "ChoiceGroupImageUtil" "org.allbinary.image")

