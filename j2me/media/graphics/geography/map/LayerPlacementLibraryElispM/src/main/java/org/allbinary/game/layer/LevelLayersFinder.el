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
;;;; package org.allbinary.game.layer

(defclass LevelLayersFinder (JObject)
  ((f_enumerationUtil :initform nil)))

(defvar LevelLayersFinder.jcell_instance :jnone)
(defun LevelLayersFinder.jstatic_instance ()
  (when (eq LevelLayersFinder.jcell_instance :jnone) (setq LevelLayersFinder.jcell_instance nil) (setq LevelLayersFinder.jcell_instance (LevelLayersFinder.jnew_0)))
  LevelLayersFinder.jcell_instance)
(defun LevelLayersFinder.jset_instance (value) (setq LevelLayersFinder.jcell_instance value))
(gv-define-simple-setter LevelLayersFinder.jstatic_instance LevelLayersFinder.jset_instance)

(defun LevelLayersFinder.jnew_0 ()
  (let ((this (make-instance 'LevelLayersFinder)))
    (LevelLayersFinder.jinit_0 this)
    this))

(defun LevelLayersFinder.jinit_0 (this)
    (setf (slot-value this 'f_enumerationUtil) (EnumerationUtil.jm_getInstance_0))
  this)

    
(defun LevelLayersFinder.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LevelLayersFinder.jstatic_instance)))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this LevelLayersFinder) l_hashtable)
  (let (l_smallIntegerSingletonFactory l_list l_enumeration l_layerHashtableCanBeNull l_integerCanBeNull l_cachedIntegerCanBeNull)
    (cl-block jreturn
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf l_list (BasicArrayListD.jnew_0))
        (setf l_enumeration (jm_keys_0 l_hashtable))
        (setf l_layerHashtableCanBeNull nil)
        (setf l_integerCanBeNull nil)
        (setf l_cachedIntegerCanBeNull nil)
        (cl-block jbreak (while (jm_hasMoreElements_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)
                (cl-block jcontinue
            (setf l_layerHashtableCanBeNull (jm_get_1 l_hashtable (jm_nextElement_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)))
            (setf l_integerCanBeNull (jm_get_1 l_layerHashtableCanBeNull (Layer.jstatic_ID)))
            (setf l_cachedIntegerCanBeNull (jm_getAt_1 l_smallIntegerSingletonFactory (jm_intValue_0 l_integerCanBeNull)))
            (if (not (jm_contains_1 l_list l_cachedIntegerCanBeNull))
                (progn
                (jm_add_1 l_list l_cachedIntegerCanBeNull))))))
        (cl-return-from jreturn l_list))))


(JR.classPackage "LevelLayersFinder" "org.allbinary.game.layer")

