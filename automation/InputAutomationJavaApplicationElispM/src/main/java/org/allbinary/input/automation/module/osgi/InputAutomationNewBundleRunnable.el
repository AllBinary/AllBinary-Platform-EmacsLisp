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
;;;; package org.allbinary.input.automation.module.osgi

(defclass InputAutomationNewBundleRunnable (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_inputAutomationBundleActivator :initform nil)
   (f_running :initform nil)
   (f_fileBasicArrayList :initform nil)))

(JR.registerInterfaces (quote InputAutomationNewBundleRunnable) (quote (RunnableInterface )))

(defvar InputAutomationNewBundleRunnable.jcell_FILE :jnone)
(defun InputAutomationNewBundleRunnable.jstatic_FILE ()
  (when (eq InputAutomationNewBundleRunnable.jcell_FILE :jnone) (setq InputAutomationNewBundleRunnable.jcell_FILE nil) (setq InputAutomationNewBundleRunnable.jcell_FILE "file:"))
  InputAutomationNewBundleRunnable.jcell_FILE)
(defun InputAutomationNewBundleRunnable.jset_FILE (value) (setq InputAutomationNewBundleRunnable.jcell_FILE value))
(gv-define-simple-setter InputAutomationNewBundleRunnable.jstatic_FILE InputAutomationNewBundleRunnable.jset_FILE)

(defvar InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP :jnone)
(defun InputAutomationNewBundleRunnable.jstatic_JAR_DIR_PROP ()
  (when (eq InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP :jnone) (setq InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP nil) (setq InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP "org.knopflerfish.gosg.jars"))
  InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP)
(defun InputAutomationNewBundleRunnable.jset_JAR_DIR_PROP (value) (setq InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP value))
(gv-define-simple-setter InputAutomationNewBundleRunnable.jstatic_JAR_DIR_PROP InputAutomationNewBundleRunnable.jset_JAR_DIR_PROP)

(defvar InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH :jnone)
(defun InputAutomationNewBundleRunnable.jstatic_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH ()
  (when (eq InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH :jnone) (setq InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH nil) (setq InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH "ia/auto"))
  InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH)
(defun InputAutomationNewBundleRunnable.jset_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH (value) (setq InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH value))
(gv-define-simple-setter InputAutomationNewBundleRunnable.jstatic_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH InputAutomationNewBundleRunnable.jset_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH)

(defvar InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL :jnone)
(defun InputAutomationNewBundleRunnable.jstatic_MODULES_START_LEVEL ()
  (when (eq InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL :jnone) (setq InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL 0) (setq InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL 8))
  InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL)
(defun InputAutomationNewBundleRunnable.jset_MODULES_START_LEVEL (value) (setq InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL value))
(gv-define-simple-setter InputAutomationNewBundleRunnable.jstatic_MODULES_START_LEVEL InputAutomationNewBundleRunnable.jset_MODULES_START_LEVEL)

    
(defun InputAutomationNewBundleRunnable.jnew_1 (l_inputAutomationBundleActivator)
  (let ((this (make-instance 'InputAutomationNewBundleRunnable)))
    (InputAutomationNewBundleRunnable.jinit_1 this l_inputAutomationBundleActivator)
    this))

(defun InputAutomationNewBundleRunnable.jinit_1 (this l_inputAutomationBundleActivator)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputAutomationBundleActivator) l_inputAutomationBundleActivator)
        (setf (JR.lexicalField this 'f_fileBasicArrayList) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_setThread_1) (cl-defgeneric jm_setThread_1 (this p1)))
(cl-defmethod jm_setThread_1 ((this InputAutomationNewBundleRunnable) l_thread)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this InputAutomationNewBundleRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_running)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this InputAutomationNewBundleRunnable) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_running) l_running))))

    
(unless (fboundp 'jm_updateModules_0) (cl-defgeneric jm_updateModules_0 (this)))
(cl-defmethod jm_updateModules_0 ((this InputAutomationNewBundleRunnable))
  (let (l_list l_size l_bundle l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "updateModules")
        (setf l_list (jm_findNewModules_0 this))
        (setf l_size (jm_size_0 l_list))
        (setf l_bundle nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_bundle (jm_install_1 this (jm_get_1 l_list l_index)))
            (if (not (null l_bundle))
                (progn
                (jm_start_1 l_bundle (InputAutomationNewBundleRunnable.jstatic_MODULES_START_LEVEL)))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_getAllJarSymbolicNameHashMap_0) (cl-defgeneric jm_getAllJarSymbolicNameHashMap_0 (this)))
(cl-defmethod jm_getAllJarSymbolicNameHashMap_0 ((this InputAutomationNewBundleRunnable))
  (let (l_hashMap l_jarFileBasicArrayList l_size l_file l_fileInputStream l_jarInputStream l_manifest l_symbolicName l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getAllJarSymbolicNameHashMap")
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_jarFileBasicArrayList (jm_getJarModuleFileBasicArrayList_0 this))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Jar Module Files: " (JR.str l_jarFileBasicArrayList)) this "getAllJarSymbolicNameHashMap")
        (setf l_size (jm_size_0 l_jarFileBasicArrayList))
        (setf l_file nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_file (jm_get_1 l_jarFileBasicArrayList l_index))
            (if (not (jm_isDirectory_0 l_file))
                (progn
                (setf l_fileInputStream (FileInputStream.jnew_1 l_file))
                (setf l_jarInputStream (JarInputStream.jnew_1 l_fileInputStream))
                (setf l_manifest (jm_getManifest_0 l_jarInputStream))
                (if (null l_manifest)
                    (progn
                    nil)
                    (progn
                    (setf l_symbolicName (jm_getValue_1 (jm_getMainAttributes_0 l_manifest) (Constants.jstatic_BUNDLE_SYMBOLICNAME)))
                    (if (not (null l_symbolicName))
                        (progn
                        (jm_put_2 l_hashMap l_symbolicName (URL.jnew_1 (JR.concat (InputAutomationNewBundleRunnable.jstatic_FILE) (jm_getAbsolutePath_0 l_file)))))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_getJarModuleFileBasicArrayList_0) (cl-defgeneric jm_getJarModuleFileBasicArrayList_0 (this)))
(cl-defmethod jm_getJarModuleFileBasicArrayList_0 ((this InputAutomationNewBundleRunnable))
  (let (l_baseJarPath l_jarFileFilter l_path l_file)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getJarModuleFileBasicArrayList")
        (setf l_baseJarPath (System.jm_getProperty_1 (InputAutomationNewBundleRunnable.jstatic_JAR_DIR_PROP)))
        (if (JR.startsWith l_baseJarPath (InputAutomationNewBundleRunnable.jstatic_FILE))
            (progn
            (setf l_baseJarPath (JR.substring l_baseJarPath (jm_length_0 (InputAutomationNewBundleRunnable.jstatic_FILE))))))
        (setf l_jarFileFilter (BasicFileFilterUtil.jm_getInstance_1 ".jar"))
        (setf l_path (JR.concat l_baseJarPath (InputAutomationNewBundleRunnable.jstatic_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Path: " l_path) this "getJarModuleFileBasicArrayList")
        (setf l_file (File.jnew_1 l_path))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "File: " (jm_getAbsolutePath_0 l_file)) " isDirectory: ") (JR.boolean (jm_isDirectory_0 l_file))) this "getJarModuleFileBasicArrayList")
        (cl-return-from jreturn (jm_search_2 (SubDirectory.jm_getInstance_0) l_jarFileFilter (FileWrapperUtil.jm_wrapFile_1 l_file))))))

    
(unless (fboundp 'jm_getInstalledJarSymbolicNameBasicArrayList_0) (cl-defgeneric jm_getInstalledJarSymbolicNameBasicArrayList_0 (this)))
(cl-defmethod jm_getInstalledJarSymbolicNameBasicArrayList_0 ((this InputAutomationNewBundleRunnable))
  (let (l_vector l_bundleContext l_bundleArray l_bundle l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getInstalledJarSymbolicNameBasicArrayList")
        (setf l_vector (BasicArrayListD.jnew_0))
        (setf l_bundleContext (InputAutomationBundleActivator.jm_getBundleContext_0))
        (setf l_bundleArray (jm_getBundles_0 l_bundleContext))
        (if (not (null l_bundleArray))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "bundleArray: " (JR.str (length l_bundleArray))) this "getInputAutomationModuleServices")
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_bundleArray))
                    (cl-block jcontinue
                (setf l_bundle (aref l_bundleArray l_index))
                (jm_add_1 l_vector (jm_getSymbolicName_0 l_bundle)))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn l_vector))))

    
(unless (fboundp 'jm_isInstalled_1) (cl-defgeneric jm_isInstalled_1 (this p1)))
(cl-defmethod jm_isInstalled_1 ((this InputAutomationNewBundleRunnable) l_symbolicName)
  (let (l_list l_size l_nextSymbolicName l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START) l_symbolicName) this "isInstalled")
        (setf l_list (jm_getInstalledJarSymbolicNameBasicArrayList_0 this))
        (setf l_size (jm_size_0 l_list))
        (setf l_nextSymbolicName nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextSymbolicName (jm_get_1 l_list l_index))
            (if (= (JR.compareTo l_nextSymbolicName l_symbolicName) 0)
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_findNewModules_0) (cl-defgeneric jm_findNewModules_0 (this)))
(cl-defmethod jm_findNewModules_0 ((this InputAutomationNewBundleRunnable))
  (let (l_vector l_hashMap l_set l_symbolicNameArray l_size l_symbolicName l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "findNewModules")
        (setf l_vector (BasicArrayListD.jnew_0))
        (setf l_hashMap (jm_getAllJarSymbolicNameHashMap_0 this))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "All: " (JR.str l_hashMap)) this "findNewModules")
        (setf l_set (jm_keySet_0 l_hashMap))
        (setf l_symbolicNameArray (jm_toArray_0 l_set))
        (setf l_size (length l_symbolicNameArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_symbolicName (aref l_symbolicNameArray l_index))
            (if (not (jm_isInstalled_1 this l_symbolicName))
                (progn
                (jm_add_1 l_vector (jm_get_1 l_hashMap l_symbolicName)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_vector))))

    
(unless (fboundp 'jm_install_1) (cl-defgeneric jm_install_1 (this p1)))
(cl-defmethod jm_install_1 ((this InputAutomationNewBundleRunnable) l_url)
  (let (l_bundleContext)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START) (JR.str l_url)) this "install")
        (setf l_bundleContext (InputAutomationBundleActivator.jm_getBundleContext_0))
        (cl-return-from jreturn (jm_installBundle_1 l_bundleContext (jm_toString_0 l_url))))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this InputAutomationNewBundleRunnable))
  (let (l_timeHelper)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_setRunning_1 this t)
            (setf l_timeHelper (TimeDelayHelper.jnew_1 1000))
            (cl-block jbreak (while (jm_isRunning_0 this)
                    (cl-block jcontinue
                (jm_setStartTimeTNT_0 l_timeHelper)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_ELAPSED) (JR.str (jm_getElapsedTNT_0 l_timeHelper))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
                (jm_updateModules_0 this)
                (cl-return-from jbreak))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "InputAutomationNewBundleRunnable" "RunnableInterface")


(JR.classPackage "InputAutomationNewBundleRunnable" "org.allbinary.input.automation.module.osgi")

