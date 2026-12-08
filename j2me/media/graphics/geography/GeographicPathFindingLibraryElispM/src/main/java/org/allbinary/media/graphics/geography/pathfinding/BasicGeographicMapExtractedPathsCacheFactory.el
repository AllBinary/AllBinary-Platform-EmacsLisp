;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.graphics.geography.pathfinding

(defclass BasicGeographicMapExtractedPathsCacheFactory (BaseBasicArrayListCache)
  ((f_maxConcurrentPaths :initform 0)
   (f_maxPaths :initform 0)))

(defvar BasicGeographicMapExtractedPathsCacheFactory.jcell_instance :jnone)
(defun BasicGeographicMapExtractedPathsCacheFactory.jstatic_instance ()
  (when (eq BasicGeographicMapExtractedPathsCacheFactory.jcell_instance :jnone) (setq BasicGeographicMapExtractedPathsCacheFactory.jcell_instance nil) (setq BasicGeographicMapExtractedPathsCacheFactory.jcell_instance (BasicGeographicMapExtractedPathsCacheFactory.jnew_0)))
  BasicGeographicMapExtractedPathsCacheFactory.jcell_instance)
(defun BasicGeographicMapExtractedPathsCacheFactory.jset_instance (value) (setq BasicGeographicMapExtractedPathsCacheFactory.jcell_instance value))
(gv-define-simple-setter BasicGeographicMapExtractedPathsCacheFactory.jstatic_instance BasicGeographicMapExtractedPathsCacheFactory.jset_instance)

    
(defun BasicGeographicMapExtractedPathsCacheFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicGeographicMapExtractedPathsCacheFactory.jstatic_instance)))))

    
(defun BasicGeographicMapExtractedPathsCacheFactory.jnew_0 ()
  (let ((this (make-instance 'BasicGeographicMapExtractedPathsCacheFactory)))
    (BasicGeographicMapExtractedPathsCacheFactory.jinit_0 this)
    this))

(defun BasicGeographicMapExtractedPathsCacheFactory.jinit_0 (this)
  (JR.superInit "BaseBasicArrayListCache" 0 this)
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this BasicGeographicMapExtractedPathsCacheFactory) l_maxConcurrentPaths l_maxPaths)
  (let (l_index)
    (cl-block jreturn
        (if (/= l_maxConcurrentPaths (JR.lexicalField this 'f_maxConcurrentPaths))
            (progn
            (progn
                (setf l_index l_maxConcurrentPaths)
                (cl-block jbreak (while (>= l_index (JR.lexicalField this 'f_maxConcurrentPaths))
                    (cl-block jcontinue
                (jm_add_1 (JR.lexicalField this 'f_list) (BasicArrayListS.jnew_1 l_maxPaths)))
                    (setf l_index (JR.i32 (- l_index 1))))))
            (setf (JR.lexicalField this 'f_maxConcurrentPaths) l_maxConcurrentPaths)))
        (setf (JR.lexicalField this 'f_maxPaths) l_maxPaths))))

    
(unless (fboundp 'jm_getPaths_0) (cl-defgeneric jm_getPaths_0 (this)))
(cl-defmethod jm_getPaths_0 ((this BasicGeographicMapExtractedPathsCacheFactory))
  (let ()
    (cl-block jreturn
        (if (> (jm_size_0 (JR.lexicalField this 'f_list)) 0)
            (progn
            (cl-return-from jreturn (jm_removeAt_1 (JR.lexicalField this 'f_list) 0)))
            (progn
            (cl-return-from jreturn (BasicArrayListS.jnew_1 (JR.lexicalField this 'f_maxPaths))))))))

    
(unless (fboundp 'jm_release_1) (cl-defgeneric jm_release_1 (this p1)))
(cl-defmethod jm_release_1 ((this BasicGeographicMapExtractedPathsCacheFactory) l_list)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_release_1 (BasicGeographicMapExtractedPathCacheFactory.jm_getInstance_0) (jm_get_1 l_list l_index)))
                (setf l_index (JR.i32 (- l_index 1))))))
        (jm_clear_0 l_list)
        (jm_add_1 (JR.lexicalField this 'f_list) l_list))))
(JR.inheritStatics "BasicGeographicMapExtractedPathsCacheFactory" "BaseBasicArrayListCache")


(JR.classPackage "BasicGeographicMapExtractedPathsCacheFactory" "org.allbinary.media.graphics.geography.pathfinding")

